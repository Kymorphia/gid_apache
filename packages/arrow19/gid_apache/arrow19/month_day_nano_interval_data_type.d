/// Module for [MonthDayNanoIntervalDataType] class
module gid_apache.arrow19.month_day_nano_interval_data_type;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow19.c.functions;
import gid_apache.arrow19.c.types;
import gid_apache.arrow19.interval_data_type;
import gid_apache.arrow19.types;

/** */
@gidGir("MonthDayNanoIntervalDataType", "MonthDayNanoIntervalDataTypeClass")
class MonthDayNanoIntervalDataType : gid_apache.arrow19.interval_data_type.IntervalDataType
{

  /** */
  this(void* ptr, Flag!"Take" take) nothrow
  {
    super(ptr, take);
  }

  /** */
  static GType _getGType() nothrow
  {
    import gid.core.loader : gidSymbolNotFound;
    return cast(void function())garrow_month_day_nano_interval_data_type_get_type != &gidSymbolNotFound ? garrow_month_day_nano_interval_data_type_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowMonthDayNanoIntervalDataType";
  }

  /** Returns `this`, for use in `with` statements. */
  override MonthDayNanoIntervalDataType self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow19.month_day_nano_interval_data_type.MonthDayNanoIntervalDataType]
      Returns: New builder object
  */
  static MonthDayNanoIntervalDataTypeGidBuilder builder() nothrow
  {
    return new MonthDayNanoIntervalDataTypeGidBuilder;
  }

  /** */
  this() nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType), Yes.Take);
    }
    else
    {
      GArrowMonthDayNanoIntervalDataType* _cretval;
      _cretval = garrow_month_day_nano_interval_data_type_new();
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow19.month_day_nano_interval_data_type.MonthDayNanoIntervalDataType]
class MonthDayNanoIntervalDataTypeGidBuilderImpl(T) : gid_apache.arrow19.interval_data_type.IntervalDataTypeGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow19.month_day_nano_interval_data_type.MonthDayNanoIntervalDataType]
final class MonthDayNanoIntervalDataTypeGidBuilder : MonthDayNanoIntervalDataTypeGidBuilderImpl!MonthDayNanoIntervalDataTypeGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  MonthDayNanoIntervalDataType build() nothrow
  {
    return new MonthDayNanoIntervalDataType(cast(void*)createGObject(MonthDayNanoIntervalDataType._getGType), Yes.Take);
  }
}
