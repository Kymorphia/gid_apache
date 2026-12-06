/// Module for [Decimal32ArrayBuilder] class
module gid_apache.arrow22.decimal32_array_builder;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.bytes;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid_apache.arrow22.c.functions;
import gid_apache.arrow22.c.types;
import gid_apache.arrow22.decimal32;
import gid_apache.arrow22.decimal32_data_type;
import gid_apache.arrow22.fixed_size_binary_array_builder;
import gid_apache.arrow22.types;

/** */
@gidGir("Decimal32ArrayBuilder", "Decimal32ArrayBuilderClass")
class Decimal32ArrayBuilder : gid_apache.arrow22.fixed_size_binary_array_builder.FixedSizeBinaryArrayBuilder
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
    return cast(void function())garrow_decimal32_array_builder_get_type != &gidSymbolNotFound ? garrow_decimal32_array_builder_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowDecimal32ArrayBuilder";
  }

  /** Returns `this`, for use in `with` statements. */
  override Decimal32ArrayBuilder self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow22.decimal32_array_builder.Decimal32ArrayBuilder]
      Returns: New builder object
  */
  static Decimal32ArrayBuilderGidBuilder builder() nothrow
  {
    return new Decimal32ArrayBuilderGidBuilder;
  }

  /** */
  this(gid_apache.arrow22.decimal32_data_type.Decimal32DataType dataType) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowDecimal32ArrayBuilder* _cretval;
      _cretval = garrow_decimal32_array_builder_new(dataType ? cast(GArrowDecimal32DataType*)dataType._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }

  alias appendValue = gid_apache.arrow22.fixed_size_binary_array_builder.FixedSizeBinaryArrayBuilder.appendValue;

  /** */
  bool appendValue(gid_apache.arrow22.decimal32.Decimal32 value = null)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)garrow_decimal32_array_builder_append_value(cast(GArrowDecimal32ArrayBuilder*)this._cPtr, value ? cast(GArrowDecimal32*)value._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  alias appendValues = gid_apache.arrow22.fixed_size_binary_array_builder.FixedSizeBinaryArrayBuilder.appendValues;

  /**
      Append multiple values at once. It's more efficient than multiple
      `append` and `append_null` calls.
  
      Params:
        values = The array of #GArrowDecimal32.
        isValids = The array of
            boolean that shows whether the Nth value is valid or not. If the
            Nth is_valids is true, the Nth values is valid value. Otherwise
            the Nth value is null value.
      Returns: true on success, false if there was an error.
      Throws: [ErrorWrap]
  */
  bool appendValues(gid_apache.arrow22.decimal32.Decimal32[] values, bool[] isValids = null)
  {
    bool _retval;
    long _valuesLength;
    if (values)
      _valuesLength = cast(long)values.length;

    auto _values_arr = new GArrowDecimal32*[](values.length);
    auto _values = cast(GArrowDecimal32**)_values_arr.ptr;
    foreach (i, obj; values) _values[i] = obj ? cast(GArrowDecimal32*)obj._cPtr(No.Dup) : null;
    long _isValidsLength;
    if (isValids)
      _isValidsLength = cast(long)isValids.length;

    auto _isValids_arr = new gboolean[](isValids.length);
    auto _isValids = _isValids_arr.ptr;
    foreach (i, b; isValids) _isValids[i] = cast(gboolean)b;
    GError *_err;
    _retval = cast(bool)garrow_decimal32_array_builder_append_values(cast(GArrowDecimal32ArrayBuilder*)this._cPtr, _values, _valuesLength, _isValids, _isValidsLength, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow22.decimal32_array_builder.Decimal32ArrayBuilder]
class Decimal32ArrayBuilderGidBuilderImpl(T) : gid_apache.arrow22.fixed_size_binary_array_builder.FixedSizeBinaryArrayBuilderGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow22.decimal32_array_builder.Decimal32ArrayBuilder]
final class Decimal32ArrayBuilderGidBuilder : Decimal32ArrayBuilderGidBuilderImpl!Decimal32ArrayBuilderGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  Decimal32ArrayBuilder build() nothrow
  {
    return new Decimal32ArrayBuilder(cast(void*)createGObject(Decimal32ArrayBuilder._getGType), Yes.Take);
  }
}
