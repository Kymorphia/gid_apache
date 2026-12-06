/// Module for [LargeBinaryScalar] class
module gid_apache.arrow19.large_binary_scalar;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow19.base_binary_scalar;
import gid_apache.arrow19.buffer;
import gid_apache.arrow19.c.functions;
import gid_apache.arrow19.c.types;
import gid_apache.arrow19.types;

/** */
@gidGir("LargeBinaryScalar", "LargeBinaryScalarClass")
class LargeBinaryScalar : gid_apache.arrow19.base_binary_scalar.BaseBinaryScalar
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
    return cast(void function())garrow_large_binary_scalar_get_type != &gidSymbolNotFound ? garrow_large_binary_scalar_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowLargeBinaryScalar";
  }

  /** Returns `this`, for use in `with` statements. */
  override LargeBinaryScalar self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow19.large_binary_scalar.LargeBinaryScalar]
      Returns: New builder object
  */
  static LargeBinaryScalarGidBuilder builder() nothrow
  {
    return new LargeBinaryScalarGidBuilder;
  }

  /** */
  this(gid_apache.arrow19.buffer.Buffer value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowLargeBinaryScalar* _cretval;
      _cretval = garrow_large_binary_scalar_new(value ? cast(GArrowBuffer*)value._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow19.large_binary_scalar.LargeBinaryScalar]
class LargeBinaryScalarGidBuilderImpl(T) : gid_apache.arrow19.base_binary_scalar.BaseBinaryScalarGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow19.large_binary_scalar.LargeBinaryScalar]
final class LargeBinaryScalarGidBuilder : LargeBinaryScalarGidBuilderImpl!LargeBinaryScalarGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  LargeBinaryScalar build() nothrow
  {
    return new LargeBinaryScalar(cast(void*)createGObject(LargeBinaryScalar._getGType), Yes.Take);
  }
}
