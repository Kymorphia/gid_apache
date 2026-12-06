/// Module for [BufferOutputStream] class
module gid_apache.arrow20.buffer_output_stream;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow20.c.functions;
import gid_apache.arrow20.c.types;
import gid_apache.arrow20.file;
import gid_apache.arrow20.file_mixin;
import gid_apache.arrow20.output_stream;
import gid_apache.arrow20.resizable_buffer;
import gid_apache.arrow20.types;
import gid_apache.arrow20.writable;
import gid_apache.arrow20.writable_mixin;

/** */
@gidGir("BufferOutputStream", "BufferOutputStreamClass")
class BufferOutputStream : gid_apache.arrow20.output_stream.OutputStream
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
    return cast(void function())garrow_buffer_output_stream_get_type != &gidSymbolNotFound ? garrow_buffer_output_stream_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowBufferOutputStream";
  }

  /** Returns `this`, for use in `with` statements. */
  override BufferOutputStream self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow20.buffer_output_stream.BufferOutputStream]
      Returns: New builder object
  */
  static BufferOutputStreamGidBuilder builder() nothrow
  {
    return new BufferOutputStreamGidBuilder;
  }

  /** */
  this(gid_apache.arrow20.resizable_buffer.ResizableBuffer buffer) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowBufferOutputStream* _cretval;
      _cretval = garrow_buffer_output_stream_new(buffer ? cast(GArrowResizableBuffer*)buffer._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow20.buffer_output_stream.BufferOutputStream]
class BufferOutputStreamGidBuilderImpl(T) : gid_apache.arrow20.output_stream.OutputStreamGidBuilderImpl!T
{

}

/// Fluent builder for [gid_apache.arrow20.buffer_output_stream.BufferOutputStream]
final class BufferOutputStreamGidBuilder : BufferOutputStreamGidBuilderImpl!BufferOutputStreamGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  BufferOutputStream build() nothrow
  {
    return new BufferOutputStream(cast(void*)createGObject(BufferOutputStream._getGType), Yes.Take);
  }
}
