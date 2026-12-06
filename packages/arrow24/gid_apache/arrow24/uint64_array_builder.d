/// Module for [UInt64ArrayBuilder] class
module gid_apache.arrow24.uint64_array_builder;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid_apache.arrow24.array_builder;
import gid_apache.arrow24.c.functions;
import gid_apache.arrow24.c.types;
import gid_apache.arrow24.types;

/** */
@gidGir("UInt64ArrayBuilder", "UInt64ArrayBuilderClass")
class UInt64ArrayBuilder : gid_apache.arrow24.array_builder.ArrayBuilder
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
    return cast(void function())garrow_uint64_array_builder_get_type != &gidSymbolNotFound ? garrow_uint64_array_builder_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowUInt64ArrayBuilder";
  }

  /** Returns `this`, for use in `with` statements. */
  override UInt64ArrayBuilder self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow24.uint64_array_builder.UInt64ArrayBuilder]
      Returns: New builder object
  */
  static UInt64ArrayBuilderGidBuilder builder() nothrow
  {
    return new UInt64ArrayBuilderGidBuilder;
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
      GArrowUInt64ArrayBuilder* _cretval;
      _cretval = garrow_uint64_array_builder_new();
      this(_cretval, Yes.Take);
    }
  }

  /** */
  bool append(ulong value)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)garrow_uint64_array_builder_append(cast(GArrowUInt64ArrayBuilder*)this._cPtr, value, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /** */
  bool appendValue(ulong value)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)garrow_uint64_array_builder_append_value(cast(GArrowUInt64ArrayBuilder*)this._cPtr, value, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Append multiple values at once. It's more efficient than multiple
      `append` and `append_null` calls.
  
      Params:
        values = The array of uint64.
        isValids = The array of
            boolean that shows whether the Nth value is valid or not. If the
            Nth `is_valids` is true, the Nth `values` is valid value. Otherwise
            the Nth value is null value.
      Returns: true on success, false if there was an error.
      Throws: [ErrorWrap]
  */
  bool appendValues(ulong[] values, bool[] isValids = null)
  {
    bool _retval;
    long _valuesLength;
    if (values)
      _valuesLength = cast(long)values.length;

    auto _values = cast(ulong*)values.ptr;
    long _isValidsLength;
    if (isValids)
      _isValidsLength = cast(long)isValids.length;

    auto _isValids_arr = new gboolean[](isValids.length);
    auto _isValids = _isValids_arr.ptr;
    foreach (i, b; isValids) _isValids[i] = cast(gboolean)b;
    GError *_err;
    _retval = cast(bool)garrow_uint64_array_builder_append_values(cast(GArrowUInt64ArrayBuilder*)this._cPtr, _values, _valuesLength, _isValids, _isValidsLength, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow24.uint64_array_builder.UInt64ArrayBuilder]
class UInt64ArrayBuilderGidBuilderImpl(T) : gid_apache.arrow24.array_builder.ArrayBuilderGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow24.uint64_array_builder.UInt64ArrayBuilder]
final class UInt64ArrayBuilderGidBuilder : UInt64ArrayBuilderGidBuilderImpl!UInt64ArrayBuilderGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  UInt64ArrayBuilder build() nothrow
  {
    return new UInt64ArrayBuilder(cast(void*)createGObject(UInt64ArrayBuilder._getGType), Yes.Take);
  }
}
