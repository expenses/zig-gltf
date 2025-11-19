//! By convention, root.zig is the root source file when making a library.
const std = @import("std");

pub const DefaultAttributes = struct {
    //NORMAL: u64,
    POSITION: u64,
    //TEXCOORD_0: u64
};

pub const Params = struct {
    names: bool = true,
    asset_info: bool = false
};

pub fn Gltf(params: Params, comptime Attributes: type) type {
    const Accessor = struct {
        bufferView: ?u64 = null,
        count: u64,
        byteOffset: u64 = 0,
        normalized: bool = false
    };

    const BufferView = struct {
        buffer: u64
    };

    const Buffer = struct {
        byteLength: u64,
        uri: []const u8
    };

    const Image = struct {
        uri: []const u8
    };

    const TextureInfo = struct {
        index: u64
    };

    const Material = if (params.names) struct {
        name:[]const u8,
        emissiveFactor: [3]f32,
        emissiveTexture: TextureInfo,
        normalTexture: TextureInfo,
        occlusionTexture: TextureInfo,
        pbrMetallicRoughness: struct {
            baseColorTexture: TextureInfo,
            metallicRoughnessTexture: TextureInfo,
        }
    } else struct {
        emissiveFactor: [3]f32,
        emissiveTexture: TextureInfo,
        normalTexture: TextureInfo,
        occlusionTexture: TextureInfo,
        pbrMetallicRoughness: struct {
            baseColorTexture: TextureInfo,
            metallicRoughnessTexture: TextureInfo,
        }
    };

    const Primitive = struct {
        attributes: Attributes,
        indices: u64,
        material: u64,
    };

    const Mesh = if (params.names) struct {
        name: []const u8,
        primitives: []Primitive,
    } else struct {
        primitives: []Primitive,
    };

    const Texture = struct {
        sampler: u64,
        source: u64
    };

    const Node = if (params.names) struct {
        name: []const u8,
        mesh: u64,
        rotation: [4]f32
    } else struct {
        mesh: u64,
        rotation: [4]f32
    };

    return if (params.asset_info) struct {
        accessors: []Accessor,
        bufferViews: []BufferView,
        buffers: []Buffer,
        images: []Image,
        materials: []Material,
        meshes: []Mesh,
        textures: []Texture,
        asset: struct {
            generator: []const u8,
            version: []const u8
        }
    } else struct {
        accessors: []Accessor,
        bufferViews: []BufferView,
        buffers: []Buffer,
        images: []Image,
        materials: []Material,
        meshes: []Mesh,
        textures: []Texture,
        nodes: []Node,
    };
}
