/// Module for [UUIDDataType] class
module gid_apache.arrow22.uuiddata_type;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid_apache.arrow22.c.functions;
import gid_apache.arrow22.c.types;
import gid_apache.arrow22.extension_data_type;
import gid_apache.arrow22.types;

/** */
@gidGir("UUIDDataType", "UUIDDataTypeClass")
class UUIDDataType : gid_apache.arrow22.extension_data_type.ExtensionDataType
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
    return cast(void function())garrow_uuid_data_type_get_type != &gidSymbolNotFound ? garrow_uuid_data_type_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowUUIDDataType";
  }

  /** Returns `this`, for use in `with` statements. */
  override UUIDDataType self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow22.uuiddata_type.UUIDDataType]
      Returns: New builder object
  */
  static UUIDDataTypeGidBuilder builder() nothrow
  {
    return new UUIDDataTypeGidBuilder;
  }

  /** */
  this()
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType), Yes.Take);
    }
    else
    {
      GArrowUUIDDataType* _cretval;
      GError *_err;
      _cretval = garrow_uuid_data_type_new(&_err);
      if (_err)
        throw new ErrorWrap(_err, Yes.Take);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow22.uuiddata_type.UUIDDataType]
class UUIDDataTypeGidBuilderImpl(T) : gid_apache.arrow22.extension_data_type.ExtensionDataTypeGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow22.uuiddata_type.UUIDDataType]
final class UUIDDataTypeGidBuilder : UUIDDataTypeGidBuilderImpl!UUIDDataTypeGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  UUIDDataType build() nothrow
  {
    return new UUIDDataType(cast(void*)createGObject(UUIDDataType._getGType), Yes.Take);
  }
}
