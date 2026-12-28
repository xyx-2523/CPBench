import hashlib
import json
import os
import pickle
from pathlib import Path

from rdkit import Chem

ROOT = Path(__file__).resolve().parent
CACHE_CCD = Path(os.environ['BOLTZ_CACHE_DIR']) / 'ccd.pkl'


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open('rb') as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b''):
            digest.update(block)
    return digest.hexdigest()


def main():
    before = sha256(CACHE_CCD)
    with CACHE_CCD.open('rb') as handle:
        components = pickle.load(handle)
    if 'DTY' not in components:
        raise RuntimeError('DTY missing')
    base = components['DTY']
    base_conf = base.GetConformer()
    names = {atom.GetProp('name'): atom.GetIdx() for atom in base.GetAtoms() if atom.HasProp('name')}
    n_idx = names['N']

    editable = Chem.RWMol(base)
    cap_c = editable.AddAtom(Chem.Atom(6))
    cap_ch2 = editable.AddAtom(Chem.Atom(6))
    cap_o = editable.AddAtom(Chem.Atom(8))
    editable.AddBond(n_idx, cap_c, Chem.BondType.SINGLE)
    editable.AddBond(cap_c, cap_ch2, Chem.BondType.SINGLE)
    editable.AddBond(cap_c, cap_o, Chem.BondType.DOUBLE)
    mol = editable.GetMol()
    for idx, name in ((cap_c, 'CAC'), (cap_ch2, 'CAP'), (cap_o, 'OAC')):
        atom = mol.GetAtomWithIdx(idx)
        atom.SetProp('name', name)
        atom.SetProp('leaving_atom', '0')

    conformer = Chem.Conformer(mol.GetNumAtoms())
    for idx in range(base.GetNumAtoms()):
        conformer.SetAtomPosition(idx, base_conf.GetAtomPosition(idx))
    n_pos = base_conf.GetAtomPosition(n_idx)
    conformer.SetAtomPosition(cap_c, Chem.rdGeometry.Point3D(n_pos.x + 1.30, n_pos.y, n_pos.z))
    conformer.SetAtomPosition(cap_ch2, Chem.rdGeometry.Point3D(n_pos.x + 2.80, n_pos.y, n_pos.z))
    conformer.SetAtomPosition(cap_o, Chem.rdGeometry.Point3D(n_pos.x + 0.70, n_pos.y + 1.15, n_pos.z))
    conformer.SetProp('name', 'Ideal')
    conformer.SetProp('coord_generation', 'CPBench 8R8U full N-chloroacetyl-D-Tyr residue')
    mol.AddConformer(conformer, assignId=True)
    mol.SetProp('PDB_NAME', '8RT')
    Chem.SetDefaultPickleProperties(Chem.PropertyPickleOptions.AllProps)
    Chem.AssignStereochemistry(mol, cleanIt=True, force=True)
    components['8RT'] = mol

    with CACHE_CCD.open('wb') as handle:
        pickle.dump(components, handle)
    manifest = {
        'component': '8RT',
        'description': 'N-chloroacetyl-D-Tyr1 residue with CAC/CAP/OAC cap atoms',
        'base_component': 'DTY',
        'added_atoms': [['CAC', 'C'], ['CAP', 'C'], ['OAC', 'O']],
        'added_bonds': [['N', 'CAC'], ['CAC', 'CAP'], ['CAC', 'OAC']],
        'external_bond': ['B', 1, 'CAP', 'B', 12, 'SG'],
        'ccd_before_sha256': before,
        'ccd_after_sha256': sha256(CACHE_CCD),
    }
    (ROOT / 'manifest_8RT_ccd.json').write_text(json.dumps(manifest, indent=2) + '\n')
    print(json.dumps(manifest, indent=2))


if __name__ == '__main__':
    main()
