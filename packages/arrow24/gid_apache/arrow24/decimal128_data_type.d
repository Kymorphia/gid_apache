/// Module for [Decimal128DataType] class
module gid_apache.arrow24.decimal128_data_type;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid_apache.arrow24.c.functions;
import gid_apache.arrow24.c.types;
import gid_apache.arrow24.decimal_data_type;
import gid_apache.arrow24.types;

/** */
@gidGir("Decimal128DataType", "Decimal128DataTypeClass")
class Decimal128DataType : gid_apache.arrow24.decimal_data_type.DecimalDataType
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
    return cast(void function())garrow_decimal128_data_type_get_type != &gidSymbolNotFound ? garrow_decimal128_data_type_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowDecimal128DataType";
  }

  /** Returns `this`, for use in `with` statements. */
  override Decimal128DataType self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow24.decimal128_data_type.Decimal128DataType]
      Returns: New builder object
  */
  static Decimal128DataTypeGidBuilder builder() nothrow
  {
    return new Decimal128DataTypeGidBuilder;
  }

  /** */
  this(int precision, int scale)
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowDecimal128DataType* _cretval;
      GError *_err;
      _cretval = garrow_decimal128_data_type_new(precision, scale, &_err);
      if (_err)
        throw new ErrorWrap(_err, Yes.Take);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  static int maxPrecision() nothrow
  {
    int _retval;
    _retval = garrow_decimal128_data_type_max_precision();
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow24.decimal128_data_type.Decimal128DataType]
class Decimal128DataTypeGidBuilderImpl(T) : gid_apache.arrow24.decimal_data_type.DecimalDataTypeGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow24.decimal128_data_type.Decimal128DataType]
final class Decimal128DataTypeGidBuilder : Decimal128DataTypeGidBuilderImpl!Decimal128DataTypeGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  Decimal128DataType build() nothrow
  {
    return new Decimal128DataType(cast(void*)createGObject(Decimal128DataType._getGType), Yes.Take);
  }
}
