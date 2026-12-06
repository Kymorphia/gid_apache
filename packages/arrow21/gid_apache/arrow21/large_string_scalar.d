/// Module for [LargeStringScalar] class
module gid_apache.arrow21.large_string_scalar;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow21.base_binary_scalar;
import gid_apache.arrow21.buffer;
import gid_apache.arrow21.c.functions;
import gid_apache.arrow21.c.types;
import gid_apache.arrow21.types;

/** */
@gidGir("LargeStringScalar", "LargeStringScalarClass")
class LargeStringScalar : gid_apache.arrow21.base_binary_scalar.BaseBinaryScalar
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
    return cast(void function())garrow_large_string_scalar_get_type != &gidSymbolNotFound ? garrow_large_string_scalar_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowLargeStringScalar";
  }

  /** Returns `this`, for use in `with` statements. */
  override LargeStringScalar self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow21.large_string_scalar.LargeStringScalar]
      Returns: New builder object
  */
  static LargeStringScalarGidBuilder builder() nothrow
  {
    return new LargeStringScalarGidBuilder;
  }

  /** */
  this(gid_apache.arrow21.buffer.Buffer value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowLargeStringScalar* _cretval;
      _cretval = garrow_large_string_scalar_new(value ? cast(GArrowBuffer*)value._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow21.large_string_scalar.LargeStringScalar]
class LargeStringScalarGidBuilderImpl(T) : gid_apache.arrow21.base_binary_scalar.BaseBinaryScalarGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow21.large_string_scalar.LargeStringScalar]
final class LargeStringScalarGidBuilder : LargeStringScalarGidBuilderImpl!LargeStringScalarGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  LargeStringScalar build() nothrow
  {
    return new LargeStringScalar(cast(void*)createGObject(LargeStringScalar._getGType), Yes.Take);
  }
}
