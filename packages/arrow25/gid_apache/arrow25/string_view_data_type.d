/// Module for [StringViewDataType] class
module gid_apache.arrow25.string_view_data_type;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow25.binary_view_data_type;
import gid_apache.arrow25.c.functions;
import gid_apache.arrow25.c.types;
import gid_apache.arrow25.types;

/** */
@gidGir("StringViewDataType", "StringViewDataTypeClass")
class StringViewDataType : gid_apache.arrow25.binary_view_data_type.BinaryViewDataType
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
    return cast(void function())garrow_string_view_data_type_get_type != &gidSymbolNotFound ? garrow_string_view_data_type_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowStringViewDataType";
  }

  /** Returns `this`, for use in `with` statements. */
  override StringViewDataType self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow25.string_view_data_type.StringViewDataType]
      Returns: New builder object
  */
  static StringViewDataTypeGidBuilder builder() nothrow
  {
    return new StringViewDataTypeGidBuilder;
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
      GArrowStringViewDataType* _cretval;
      _cretval = garrow_string_view_data_type_new();
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow25.string_view_data_type.StringViewDataType]
class StringViewDataTypeGidBuilderImpl(T) : gid_apache.arrow25.binary_view_data_type.BinaryViewDataTypeGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow25.string_view_data_type.StringViewDataType]
final class StringViewDataTypeGidBuilder : StringViewDataTypeGidBuilderImpl!StringViewDataTypeGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  StringViewDataType build() nothrow
  {
    return new StringViewDataType(cast(void*)createGObject(StringViewDataType._getGType), Yes.Take);
  }
}
