/// Module for [LargeListDataType] class
module gid_apache.arrow19.large_list_data_type;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow19.c.functions;
import gid_apache.arrow19.c.types;
import gid_apache.arrow19.data_type;
import gid_apache.arrow19.field;
import gid_apache.arrow19.types;

/** */
@gidGir("LargeListDataType", "LargeListDataTypeClass")
class LargeListDataType : gid_apache.arrow19.data_type.DataType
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
    return cast(void function())garrow_large_list_data_type_get_type != &gidSymbolNotFound ? garrow_large_list_data_type_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowLargeListDataType";
  }

  /** Returns `this`, for use in `with` statements. */
  override LargeListDataType self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow19.large_list_data_type.LargeListDataType]
      Returns: New builder object
  */
  static LargeListDataTypeGidBuilder builder() nothrow
  {
    return new LargeListDataTypeGidBuilder;
  }

  /** */
  this(gid_apache.arrow19.field.Field field) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowLargeListDataType* _cretval;
      _cretval = garrow_large_list_data_type_new(field ? cast(GArrowField*)field._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  gid_apache.arrow19.field.Field getField() nothrow
  {
    GArrowField* _cretval;
    _cretval = garrow_large_list_data_type_get_field(cast(GArrowLargeListDataType*)this._cPtr);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow19.field.Field)(cast(GArrowField*)_cretval, Yes.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow19.large_list_data_type.LargeListDataType]
class LargeListDataTypeGidBuilderImpl(T) : gid_apache.arrow19.data_type.DataTypeGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow19.large_list_data_type.LargeListDataType]
final class LargeListDataTypeGidBuilder : LargeListDataTypeGidBuilderImpl!LargeListDataTypeGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  LargeListDataType build() nothrow
  {
    return new LargeListDataType(cast(void*)createGObject(LargeListDataType._getGType), Yes.Take);
  }
}
