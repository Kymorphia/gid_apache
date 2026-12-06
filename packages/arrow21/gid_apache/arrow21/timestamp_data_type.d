/// Module for [TimestampDataType] class
module gid_apache.arrow21.timestamp_data_type;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.time_zone;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow21.c.functions;
import gid_apache.arrow21.c.types;
import gid_apache.arrow21.temporal_data_type;
import gid_apache.arrow21.types;

/** */
@gidGir("TimestampDataType", "TimestampDataTypeClass")
class TimestampDataType : gid_apache.arrow21.temporal_data_type.TemporalDataType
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
    return cast(void function())garrow_timestamp_data_type_get_type != &gidSymbolNotFound ? garrow_timestamp_data_type_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowTimestampDataType";
  }

  /** Returns `this`, for use in `with` statements. */
  override TimestampDataType self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow21.timestamp_data_type.TimestampDataType]
      Returns: New builder object
  */
  static TimestampDataTypeGidBuilder builder() nothrow
  {
    return new TimestampDataTypeGidBuilder;
  }

  /**
      Get `timeZone` property.
      Returns: The time zone of this data type.
  */
  @property gid.glib2.time_zone.TimeZone timeZone() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(gid.glib2.time_zone.TimeZone)("time-zone");
  }

  /** */
  this(gid_apache.arrow21.types.TimeUnit unit, gid.glib2.time_zone.TimeZone timeZone = null) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowTimestampDataType* _cretval;
      _cretval = garrow_timestamp_data_type_new(unit, timeZone ? cast(GTimeZone*)timeZone._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  gid_apache.arrow21.types.TimeUnit getUnit() nothrow
  {
    GArrowTimeUnit _cretval;
    _cretval = garrow_timestamp_data_type_get_unit(cast(GArrowTimestampDataType*)this._cPtr);
    gid_apache.arrow21.types.TimeUnit _retval = cast(gid_apache.arrow21.types.TimeUnit)_cretval;
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow21.timestamp_data_type.TimestampDataType]
class TimestampDataTypeGidBuilderImpl(T) : gid_apache.arrow21.temporal_data_type.TemporalDataTypeGidBuilderImpl!T
{

  /**
      Set `timeZone` property.
      Params:
        propval = The time zone of this data type.
      Returns: Builder instance for fluent chaining
  */
  T timeZone(gid.glib2.time_zone.TimeZone propval) nothrow
  {
    return setProperty("time-zone", propval);
  }
}

/// Fluent builder for [gid_apache.arrow21.timestamp_data_type.TimestampDataType]
final class TimestampDataTypeGidBuilder : TimestampDataTypeGidBuilderImpl!TimestampDataTypeGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  TimestampDataType build() nothrow
  {
    return new TimestampDataType(cast(void*)createGObject(TimestampDataType._getGType), Yes.Take);
  }
}
