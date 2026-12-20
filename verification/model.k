import std;
import scene_obj from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let arities: i64[3] = [2, 3, 4];
    let refs:    i64[3] = [0, 4, 5];
    for ai in 0..3 {
        for ri in 0..3 {
            let ar = arities[ai];
            let rf = refs[ri];
            var o = scene_obj::ObjFaceSpec { vertex_count: 4, face_count: 2, verts_per_face: ar, max_ref_idx: rf };
            let res = scene_obj::read_faces(o);
            let exp = (ar >= 3 && ar <= 4) && (rf >= 1 && rf <= 4);
            let post = if exp {
                res.rc == 0 && res.triangulated_count == 2 * (ar - 2)
            } else {
                res.rc > 0 && res.triangulated_count == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
