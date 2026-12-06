/// Module for [UInt16Array] class
module gid_apache.arrow24.uint16_array;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid_apache.arrow24.buffer;
import gid_apache.arrow24.c.functions;
import gid_apache.arrow24.c.types;
import gid_apache.arrow24.numeric_array;
import gid_apache.arrow24.types;

/** */
@gidGir("UInt16Array", "UInt16ArrayClass")
class UInt16Array : gid_apache.arrow24.numeric_array.NumericArray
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
    return cast(void function())garrow_uint16_array_get_type != &gidSymbolNotFound ? garrow_uint16_array_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowUInt16Array";
  }

  /** Returns `this`, for use in `with` statements. */
  override UInt16Array self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow24.uint16_array.UInt16Array]
      Returns: New builder object
  */
  static UInt16ArrayGidBuilder builder() nothrow
  {
    return new UInt16ArrayGidBuilder;
  }

  /** */
  this(long length, gid_apache.arrow24.buffer.Buffer data, gid_apache.arrow24.buffer.Buffer nullBitmap, long nNulls) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowUInt16Array* _cretval;
      _cretval = garrow_uint16_array_new(length, data ? cast(GArrowBuffer*)data._cPtr(No.Dup) : null, nullBitmap ? cast(GArrowBuffer*)nullBitmap._cPtr(No.Dup) : null, nNulls);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  ushort getValue(long i) nothrow
  {
    ushort _retval;
    _retval = garrow_uint16_array_get_value(cast(GArrowUInt16Array*)this._cPtr, i);
    return _retval;
  }

  /** */
  ushort[] getValues() nothrow
  {
    const(ushort)* _cretval;
    long _cretlength;
    _cretval = garrow_uint16_array_get_values(cast(GArrowUInt16Array*)this._cPtr, &_cretlength);
    ushort[] _retval;

    if (_cretval)
    {
      _retval = cast(ushort[])_cretval[0 .. _cretlength].dup;
    }
    return _retval;
  }

  /** */
  ulong sum()
  {
    ulong _retval;
    GError *_err;
    _retval = garrow_uint16_array_sum(cast(GArrowUInt16Array*)this._cPtr, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow24.uint16_array.UInt16Array]
class UInt16ArrayGidBuilderImpl(T) : gid_apache.arrow24.numeric_array.NumericArrayGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow24.uint16_array.UInt16Array]
final class UInt16ArrayGidBuilder : UInt16ArrayGidBuilderImpl!UInt16ArrayGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  UInt16Array build() nothrow
  {
    return new UInt16Array(cast(void*)createGObject(UInt16Array._getGType), Yes.Take);
  }
}
