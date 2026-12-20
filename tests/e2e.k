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
    assert(scene_obj::obj_diagnostic(0) == "ok");
    assert(scene_obj::obj_diagnostic(1) == "invalid_vertex_or_face_count");
    assert(scene_obj::obj_diagnostic(2) == "invalid_polygon_arity");
    assert(scene_obj::obj_diagnostic(3) == "face_index_out_of_bounds");
    assert(scene_obj::obj_diagnostic(99) == "unknown_error");
    var cov_s_1 = scene_obj::ObjFaceSpec { vertex_count: 0, face_count: 2, verts_per_face: 4, max_ref_idx: 4 };
    let cov_r_1 = scene_obj::read_faces(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = scene_obj::ObjFaceSpec { vertex_count: 4, face_count: 2, verts_per_face: 2, max_ref_idx: 4 };
    let cov_r_2 = scene_obj::read_faces(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
