/// Module for [UInt16Scalar] class
module gid_apache.arrow20.uint16_scalar;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow20.c.functions;
import gid_apache.arrow20.c.types;
import gid_apache.arrow20.scalar;
import gid_apache.arrow20.types;

/** */
@gidGir("UInt16Scalar", "UInt16ScalarClass")
class UInt16Scalar : gid_apache.arrow20.scalar.Scalar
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
    return cast(void function())garrow_uint16_scalar_get_type != &gidSymbolNotFound ? garrow_uint16_scalar_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowUInt16Scalar";
  }

  /** Returns `this`, for use in `with` statements. */
  override UInt16Scalar self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow20.uint16_scalar.UInt16Scalar]
      Returns: New builder object
  */
  static UInt16ScalarGidBuilder builder() nothrow
  {
    return new UInt16ScalarGidBuilder;
  }

  /** */
  this(ushort value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowUInt16Scalar* _cretval;
      _cretval = garrow_uint16_scalar_new(value);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  ushort getValue() nothrow
  {
    ushort _retval;
    _retval = garrow_uint16_scalar_get_value(cast(GArrowUInt16Scalar*)this._cPtr);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow20.uint16_scalar.UInt16Scalar]
class UInt16ScalarGidBuilderImpl(T) : gid_apache.arrow20.scalar.ScalarGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow20.uint16_scalar.UInt16Scalar]
final class UInt16ScalarGidBuilder : UInt16ScalarGidBuilderImpl!UInt16ScalarGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  UInt16Scalar build() nothrow
  {
    return new UInt16Scalar(cast(void*)createGObject(UInt16Scalar._getGType), Yes.Take);
  }
}
