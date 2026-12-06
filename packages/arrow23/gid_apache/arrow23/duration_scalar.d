/// Module for [DurationScalar] class
module gid_apache.arrow23.duration_scalar;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow23.c.functions;
import gid_apache.arrow23.c.types;
import gid_apache.arrow23.duration_data_type;
import gid_apache.arrow23.scalar;
import gid_apache.arrow23.types;

/** */
@gidGir("DurationScalar", "DurationScalarClass")
class DurationScalar : gid_apache.arrow23.scalar.Scalar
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
    return cast(void function())garrow_duration_scalar_get_type != &gidSymbolNotFound ? garrow_duration_scalar_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowDurationScalar";
  }

  /** Returns `this`, for use in `with` statements. */
  override DurationScalar self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow23.duration_scalar.DurationScalar]
      Returns: New builder object
  */
  static DurationScalarGidBuilder builder() nothrow
  {
    return new DurationScalarGidBuilder;
  }

  /** */
  this(gid_apache.arrow23.duration_data_type.DurationDataType dataType, long value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowDurationScalar* _cretval;
      _cretval = garrow_duration_scalar_new(dataType ? cast(GArrowDurationDataType*)dataType._cPtr(No.Dup) : null, value);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  long getValue() nothrow
  {
    long _retval;
    _retval = garrow_duration_scalar_get_value(cast(GArrowDurationScalar*)this._cPtr);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow23.duration_scalar.DurationScalar]
class DurationScalarGidBuilderImpl(T) : gid_apache.arrow23.scalar.ScalarGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow23.duration_scalar.DurationScalar]
final class DurationScalarGidBuilder : DurationScalarGidBuilderImpl!DurationScalarGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  DurationScalar build() nothrow
  {
    return new DurationScalar(cast(void*)createGObject(DurationScalar._getGType), Yes.Take);
  }
}
