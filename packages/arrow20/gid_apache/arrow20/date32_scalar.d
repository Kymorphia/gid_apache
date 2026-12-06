/// Module for [Date32Scalar] class
module gid_apache.arrow20.date32_scalar;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow20.c.functions;
import gid_apache.arrow20.c.types;
import gid_apache.arrow20.scalar;
import gid_apache.arrow20.types;

/** */
@gidGir("Date32Scalar", "Date32ScalarClass")
class Date32Scalar : gid_apache.arrow20.scalar.Scalar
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
    return cast(void function())garrow_date32_scalar_get_type != &gidSymbolNotFound ? garrow_date32_scalar_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowDate32Scalar";
  }

  /** Returns `this`, for use in `with` statements. */
  override Date32Scalar self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow20.date32_scalar.Date32Scalar]
      Returns: New builder object
  */
  static Date32ScalarGidBuilder builder() nothrow
  {
    return new Date32ScalarGidBuilder;
  }

  /** */
  this(int value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowDate32Scalar* _cretval;
      _cretval = garrow_date32_scalar_new(value);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  int getValue() nothrow
  {
    int _retval;
    _retval = garrow_date32_scalar_get_value(cast(GArrowDate32Scalar*)this._cPtr);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow20.date32_scalar.Date32Scalar]
class Date32ScalarGidBuilderImpl(T) : gid_apache.arrow20.scalar.ScalarGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow20.date32_scalar.Date32Scalar]
final class Date32ScalarGidBuilder : Date32ScalarGidBuilderImpl!Date32ScalarGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  Date32Scalar build() nothrow
  {
    return new Date32Scalar(cast(void*)createGObject(Date32Scalar._getGType), Yes.Take);
  }
}
