namespace scene_obj;

import std;
import .internal.scene_obj_core;

struct ObjFaceSpec {
    vertex_count:   i64 = 4,
    face_count:     i64 = 1,
    verts_per_face: i64 = 3,
    max_ref_idx:    i64 = 3,
}

struct ObjMesh {
    ok:                 bool = false,
    rc:                 i64  = 0,
    face_count:         i64  = 0,
    triangulated_count: i64  = 0,
}

inline fn obj_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_vertex_or_face_count"; }
    if rc == 2 { return "invalid_polygon_arity"; }
    if rc == 3 { return "face_index_out_of_bounds"; }
    return "unknown_error";
}

inline fn read_faces(req: ObjFaceSpec&) -> ObjMesh {
    if req.vertex_count <= 0 || req.face_count <= 0 {
        return ObjMesh { ok: false, rc: 1, .. };
    }
    if req.verts_per_face < 3 || req.verts_per_face > 4 {
        return ObjMesh { ok: false, rc: 2, .. };
    }
    if req.max_ref_idx < 1 || req.max_ref_idx > req.vertex_count {
        return ObjMesh { ok: false, rc: 3, .. };
    }
    return ObjMesh {
        ok:                 true,
        rc:                 0,
        face_count:         req.face_count,
        triangulated_count: req.face_count * scene_obj_core::fan_triangles(req.verts_per_face),
    };
}
