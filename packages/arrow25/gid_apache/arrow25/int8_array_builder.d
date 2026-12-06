/// Module for [Int8ArrayBuilder] class
module gid_apache.arrow25.int8_array_builder;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid_apache.arrow25.array_builder;
import gid_apache.arrow25.c.functions;
import gid_apache.arrow25.c.types;
import gid_apache.arrow25.types;

/** */
@gidGir("Int8ArrayBuilder", "Int8ArrayBuilderClass")
class Int8ArrayBuilder : gid_apache.arrow25.array_builder.ArrayBuilder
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
    return cast(void function())garrow_int8_array_builder_get_type != &gidSymbolNotFound ? garrow_int8_array_builder_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowInt8ArrayBuilder";
  }

  /** Returns `this`, for use in `with` statements. */
  override Int8ArrayBuilder self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow25.int8_array_builder.Int8ArrayBuilder]
      Returns: New builder object
  */
  static Int8ArrayBuilderGidBuilder builder() nothrow
  {
    return new Int8ArrayBuilderGidBuilder;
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
      GArrowInt8ArrayBuilder* _cretval;
      _cretval = garrow_int8_array_builder_new();
      this(_cretval, Yes.Take);
    }
  }

  /** */
  bool append(byte value)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)garrow_int8_array_builder_append(cast(GArrowInt8ArrayBuilder*)this._cPtr, value, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /** */
  bool appendValue(byte value)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)garrow_int8_array_builder_append_value(cast(GArrowInt8ArrayBuilder*)this._cPtr, value, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Append multiple values at once. It's more efficient than multiple
      `append` and `append_null` calls.
  
      Params:
        values = The array of int8.
        isValids = The array of
            boolean that shows whether the Nth value is valid or not. If the
            Nth `is_valids` is true, the Nth `values` is valid value. Otherwise
            the Nth value is null value.
      Returns: true on success, false if there was an error.
      Throws: [ErrorWrap]
  */
  bool appendValues(byte[] values, bool[] isValids = null)
  {
    bool _retval;
    long _valuesLength;
    if (values)
      _valuesLength = cast(long)values.length;

    auto _values = cast(byte*)values.ptr;
    long _isValidsLength;
    if (isValids)
      _isValidsLength = cast(long)isValids.length;

    auto _isValids_arr = new gboolean[](isValids.length);
    auto _isValids = _isValids_arr.ptr;
    foreach (i, b; isValids) _isValids[i] = cast(gboolean)b;
    GError *_err;
    _retval = cast(bool)garrow_int8_array_builder_append_values(cast(GArrowInt8ArrayBuilder*)this._cPtr, _values, _valuesLength, _isValids, _isValidsLength, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow25.int8_array_builder.Int8ArrayBuilder]
class Int8ArrayBuilderGidBuilderImpl(T) : gid_apache.arrow25.array_builder.ArrayBuilderGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow25.int8_array_builder.Int8ArrayBuilder]
final class Int8ArrayBuilderGidBuilder : Int8ArrayBuilderGidBuilderImpl!Int8ArrayBuilderGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  Int8ArrayBuilder build() nothrow
  {
    return new Int8ArrayBuilder(cast(void*)createGObject(Int8ArrayBuilder._getGType), Yes.Take);
  }
}
