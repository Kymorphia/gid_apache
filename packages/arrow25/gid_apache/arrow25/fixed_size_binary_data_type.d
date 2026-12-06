/// Module for [FixedSizeBinaryDataType] class
module gid_apache.arrow25.fixed_size_binary_data_type;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow25.c.functions;
import gid_apache.arrow25.c.types;
import gid_apache.arrow25.fixed_width_data_type;
import gid_apache.arrow25.types;

/** */
@gidGir("FixedSizeBinaryDataType", "FixedSizeBinaryDataTypeClass")
class FixedSizeBinaryDataType : gid_apache.arrow25.fixed_width_data_type.FixedWidthDataType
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
    return cast(void function())garrow_fixed_size_binary_data_type_get_type != &gidSymbolNotFound ? garrow_fixed_size_binary_data_type_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowFixedSizeBinaryDataType";
  }

  /** Returns `this`, for use in `with` statements. */
  override FixedSizeBinaryDataType self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow25.fixed_size_binary_data_type.FixedSizeBinaryDataType]
      Returns: New builder object
  */
  static FixedSizeBinaryDataTypeGidBuilder builder() nothrow
  {
    return new FixedSizeBinaryDataTypeGidBuilder;
  }

  /** */
  this(int byteWidth) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowFixedSizeBinaryDataType* _cretval;
      _cretval = garrow_fixed_size_binary_data_type_new(byteWidth);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  int getByteWidth() nothrow
  {
    int _retval;
    _retval = garrow_fixed_size_binary_data_type_get_byte_width(cast(GArrowFixedSizeBinaryDataType*)this._cPtr);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow25.fixed_size_binary_data_type.FixedSizeBinaryDataType]
class FixedSizeBinaryDataTypeGidBuilderImpl(T) : gid_apache.arrow25.fixed_width_data_type.FixedWidthDataTypeGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow25.fixed_size_binary_data_type.FixedSizeBinaryDataType]
final class FixedSizeBinaryDataTypeGidBuilder : FixedSizeBinaryDataTypeGidBuilderImpl!FixedSizeBinaryDataTypeGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  FixedSizeBinaryDataType build() nothrow
  {
    return new FixedSizeBinaryDataType(cast(void*)createGObject(FixedSizeBinaryDataType._getGType), Yes.Take);
  }
}
