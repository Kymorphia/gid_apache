/// Module for [GIOOutputStream] class
module gid_apache.arrow19.giooutput_stream;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gio2.output_stream;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow19.c.functions;
import gid_apache.arrow19.c.types;
import gid_apache.arrow19.file;
import gid_apache.arrow19.file_mixin;
import gid_apache.arrow19.output_stream;
import gid_apache.arrow19.types;
import gid_apache.arrow19.writable;
import gid_apache.arrow19.writable_mixin;

/** */
@gidGir("GIOOutputStream", "GIOOutputStreamClass")
class GIOOutputStream : gid_apache.arrow19.output_stream.OutputStream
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
    return cast(void function())garrow_gio_output_stream_get_type != &gidSymbolNotFound ? garrow_gio_output_stream_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowGIOOutputStream";
  }

  /** Returns `this`, for use in `with` statements. */
  override GIOOutputStream self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow19.giooutput_stream.GIOOutputStream]
      Returns: New builder object
  */
  static GIOOutputStreamGidBuilder builder() nothrow
  {
    return new GIOOutputStreamGidBuilder;
  }

  /** */
  @property gid.gio2.output_stream.OutputStream raw() nothrow
  {
    return getRaw();
  }

  /** */
  this(gid.gio2.output_stream.OutputStream gioOutputStream) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowGIOOutputStream* _cretval;
      _cretval = garrow_gio_output_stream_new(gioOutputStream ? cast(GOutputStream*)gioOutputStream._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  gid.gio2.output_stream.OutputStream getRaw() nothrow
  {
    GOutputStream* _cretval;
    _cretval = garrow_gio_output_stream_get_raw(cast(GArrowGIOOutputStream*)this._cPtr);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid.gio2.output_stream.OutputStream)(cast(GOutputStream*)_cretval, No.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow19.giooutput_stream.GIOOutputStream]
class GIOOutputStreamGidBuilderImpl(T) : gid_apache.arrow19.output_stream.OutputStreamGidBuilderImpl!T
{


  /** */
  T raw(gid.gio2.output_stream.OutputStream propval) nothrow
  {
    return setProperty("raw", propval);
  }
}

/// Fluent builder for [gid_apache.arrow19.giooutput_stream.GIOOutputStream]
final class GIOOutputStreamGidBuilder : GIOOutputStreamGidBuilderImpl!GIOOutputStreamGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  GIOOutputStream build() nothrow
  {
    return new GIOOutputStream(cast(void*)createGObject(GIOOutputStream._getGType), Yes.Take);
  }
}
