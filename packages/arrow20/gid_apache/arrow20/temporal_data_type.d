/// Module for [TemporalDataType] class
module gid_apache.arrow20.temporal_data_type;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow20.c.functions;
import gid_apache.arrow20.c.types;
import gid_apache.arrow20.fixed_width_data_type;
import gid_apache.arrow20.types;

/** */
@gidGir("TemporalDataType", "TemporalDataTypeClass")
class TemporalDataType : gid_apache.arrow20.fixed_width_data_type.FixedWidthDataType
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
    return cast(void function())garrow_temporal_data_type_get_type != &gidSymbolNotFound ? garrow_temporal_data_type_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowTemporalDataType";
  }

  /** Returns `this`, for use in `with` statements. */
  override TemporalDataType self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow20.temporal_data_type.TemporalDataType]
      Returns: New builder object
  */
  static TemporalDataTypeGidBuilder builder() nothrow
  {
    return new TemporalDataTypeGidBuilder;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow20.temporal_data_type.TemporalDataType]
class TemporalDataTypeGidBuilderImpl(T) : gid_apache.arrow20.fixed_width_data_type.FixedWidthDataTypeGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow20.temporal_data_type.TemporalDataType]
final class TemporalDataTypeGidBuilder : TemporalDataTypeGidBuilderImpl!TemporalDataTypeGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  TemporalDataType build() nothrow
  {
    return new TemporalDataType(cast(void*)createGObject(TemporalDataType._getGType), Yes.Take);
  }
}
