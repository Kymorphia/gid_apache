/// Module for [ListDataType] class
module gid_apache.arrow21.list_data_type;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow21.base_list_data_type;
import gid_apache.arrow21.c.functions;
import gid_apache.arrow21.c.types;
import gid_apache.arrow21.field;
import gid_apache.arrow21.types;

/** */
@gidGir("ListDataType", "ListDataTypeClass")
class ListDataType : gid_apache.arrow21.base_list_data_type.BaseListDataType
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
    return cast(void function())garrow_list_data_type_get_type != &gidSymbolNotFound ? garrow_list_data_type_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowListDataType";
  }

  /** Returns `this`, for use in `with` statements. */
  override ListDataType self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow21.list_data_type.ListDataType]
      Returns: New builder object
  */
  static ListDataTypeGidBuilder builder() nothrow
  {
    return new ListDataTypeGidBuilder;
  }

  /** */
  this(gid_apache.arrow21.field.Field field) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowListDataType* _cretval;
      _cretval = garrow_list_data_type_new(field ? cast(GArrowField*)field._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  override gid_apache.arrow21.field.Field getField() nothrow
  {
    GArrowField* _cretval;
    _cretval = garrow_list_data_type_get_field(cast(GArrowListDataType*)this._cPtr);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow21.field.Field)(cast(GArrowField*)_cretval, Yes.Take);
    return _retval;
  }

  /** */
  gid_apache.arrow21.field.Field getValueField() nothrow
  {
    GArrowField* _cretval;
    _cretval = garrow_list_data_type_get_value_field(cast(GArrowListDataType*)this._cPtr);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow21.field.Field)(cast(GArrowField*)_cretval, Yes.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow21.list_data_type.ListDataType]
class ListDataTypeGidBuilderImpl(T) : gid_apache.arrow21.base_list_data_type.BaseListDataTypeGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow21.list_data_type.ListDataType]
final class ListDataTypeGidBuilder : ListDataTypeGidBuilderImpl!ListDataTypeGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  ListDataType build() nothrow
  {
    return new ListDataType(cast(void*)createGObject(ListDataType._getGType), Yes.Take);
  }
}
