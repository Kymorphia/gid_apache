/// Module for [LargeStringArray] class
module gid_apache.arrow26.large_string_array;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow26.buffer;
import gid_apache.arrow26.c.functions;
import gid_apache.arrow26.c.types;
import gid_apache.arrow26.large_binary_array;
import gid_apache.arrow26.types;

/** */
@gidGir("LargeStringArray", "LargeStringArrayClass")
class LargeStringArray : gid_apache.arrow26.large_binary_array.LargeBinaryArray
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
    return cast(void function())garrow_large_string_array_get_type != &gidSymbolNotFound ? garrow_large_string_array_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowLargeStringArray";
  }

  /** Returns `this`, for use in `with` statements. */
  override LargeStringArray self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow26.large_string_array.LargeStringArray]
      Returns: New builder object
  */
  static LargeStringArrayGidBuilder builder() nothrow
  {
    return new LargeStringArrayGidBuilder;
  }

  /** */
  this(long length, gid_apache.arrow26.buffer.Buffer valueOffsets, gid_apache.arrow26.buffer.Buffer valueData, gid_apache.arrow26.buffer.Buffer nullBitmap, long nNulls) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowLargeStringArray* _cretval;
      _cretval = garrow_large_string_array_new(length, valueOffsets ? cast(GArrowBuffer*)valueOffsets._cPtr(No.Dup) : null, valueData ? cast(GArrowBuffer*)valueData._cPtr(No.Dup) : null, nullBitmap ? cast(GArrowBuffer*)nullBitmap._cPtr(No.Dup) : null, nNulls);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  string getString(long i) nothrow
  {
    char* _cretval;
    _cretval = garrow_large_string_array_get_string(cast(GArrowLargeStringArray*)this._cPtr, i);
    string _retval = (cast(const(char)*)_cretval).fromCString!(Yes.Free);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow26.large_string_array.LargeStringArray]
class LargeStringArrayGidBuilderImpl(T) : gid_apache.arrow26.large_binary_array.LargeBinaryArrayGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow26.large_string_array.LargeStringArray]
final class LargeStringArrayGidBuilder : LargeStringArrayGidBuilderImpl!LargeStringArrayGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  LargeStringArray build() nothrow
  {
    return new LargeStringArray(cast(void*)createGObject(LargeStringArray._getGType), Yes.Take);
  }
}
