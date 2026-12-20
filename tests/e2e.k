import std;
import scene_obj from "..";

fn main() {
    var o = scene_obj::ObjFaceSpec { vertex_count: 4, face_count: 2, verts_per_face: 4, max_ref_idx: 4 };
    let r = scene_obj::read_faces(o);
    assert(r.ok && r.face_count == 2 && r.triangulated_count == 4);

    var bad = scene_obj::ObjFaceSpec { vertex_count: 4, face_count: 1, verts_per_face: 3, max_ref_idx: 5 };
    let e = scene_obj::read_faces(bad);
    assert(!e.ok && e.rc == 3);
    assert(scene_obj::obj_diagnostic(e.rc) == "face_index_out_of_bounds");
    print("E2E OK");
}
