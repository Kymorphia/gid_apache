/// Module for [BufferInputStream] class
module gid_apache.arrow20.buffer_input_stream;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow20.buffer;
import gid_apache.arrow20.c.functions;
import gid_apache.arrow20.c.types;
import gid_apache.arrow20.file;
import gid_apache.arrow20.file_mixin;
import gid_apache.arrow20.readable;
import gid_apache.arrow20.readable_mixin;
import gid_apache.arrow20.seekable_input_stream;
import gid_apache.arrow20.types;

/** */
@gidGir("BufferInputStream", "BufferInputStreamClass")
class BufferInputStream : gid_apache.arrow20.seekable_input_stream.SeekableInputStream
{

  /** */
  this(void* ptr, Flag!"Take" take) nothrow
  {
    super(ptr, take);
  }

  /**
      Constructor for D subclasses, creates an instance of the GType of the D class (see
      [gid.gobject2.object.DigSubclass]).
  */
  protected this() nothrow
  {
    this(_newDSubclassGObject(_dSubclassGType), Yes.Take);
  }

  /** */
  static GType _getGType() nothrow
  {
    import gid.core.loader : gidSymbolNotFound;
    return cast(void function())garrow_buffer_input_stream_get_type != &gidSymbolNotFound ? garrow_buffer_input_stream_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowBufferInputStream";
  }

  /** Returns `this`, for use in `with` statements. */
  override BufferInputStream self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow20.buffer_input_stream.BufferInputStream]
      Returns: New builder object
  */
  static BufferInputStreamGidBuilder builder() nothrow
  {
    return new BufferInputStreamGidBuilder;
  }

  /** */
  @property gid_apache.arrow20.buffer.Buffer buffer() nothrow
  {
    return getBuffer();
  }

  /** */
  this(gid_apache.arrow20.buffer.Buffer buffer) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowBufferInputStream* _cretval;
      _cretval = garrow_buffer_input_stream_new(buffer ? cast(GArrowBuffer*)buffer._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  gid_apache.arrow20.buffer.Buffer getBuffer() nothrow
  {
    GArrowBuffer* _cretval;
    _cretval = garrow_buffer_input_stream_get_buffer(cast(GArrowBufferInputStream*)this._cPtr);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow20.buffer.Buffer)(cast(GArrowBuffer*)_cretval, Yes.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow20.buffer_input_stream.BufferInputStream]
class BufferInputStreamGidBuilderImpl(T) : gid_apache.arrow20.seekable_input_stream.SeekableInputStreamGidBuilderImpl!T
{


  /** */
  T buffer(gid_apache.arrow20.buffer.Buffer propval) nothrow
  {
    return setProperty("buffer", propval);
  }
}

/// Fluent builder for [gid_apache.arrow20.buffer_input_stream.BufferInputStream]
final class BufferInputStreamGidBuilder : BufferInputStreamGidBuilderImpl!BufferInputStreamGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  BufferInputStream build() nothrow
  {
    return new BufferInputStream(cast(void*)createGObject(BufferInputStream._getGType), Yes.Take);
  }
}
