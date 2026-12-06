/// Module for [Date64ArrayBuilder] class
module gid_apache.arrow25.date64_array_builder;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid_apache.arrow25.array_builder;
import gid_apache.arrow25.c.functions;
import gid_apache.arrow25.c.types;
import gid_apache.arrow25.types;

/** */
@gidGir("Date64ArrayBuilder", "Date64ArrayBuilderClass")
class Date64ArrayBuilder : gid_apache.arrow25.array_builder.ArrayBuilder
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
    return cast(void function())garrow_date64_array_builder_get_type != &gidSymbolNotFound ? garrow_date64_array_builder_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowDate64ArrayBuilder";
  }

  /** Returns `this`, for use in `with` statements. */
  override Date64ArrayBuilder self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow25.date64_array_builder.Date64ArrayBuilder]
      Returns: New builder object
  */
  static Date64ArrayBuilderGidBuilder builder() nothrow
  {
    return new Date64ArrayBuilderGidBuilder;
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
      GArrowDate64ArrayBuilder* _cretval;
      _cretval = garrow_date64_array_builder_new();
      this(_cretval, Yes.Take);
    }
  }

  /** */
  bool append(long value)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)garrow_date64_array_builder_append(cast(GArrowDate64ArrayBuilder*)this._cPtr, value, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /** */
  bool appendValue(long value)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)garrow_date64_array_builder_append_value(cast(GArrowDate64ArrayBuilder*)this._cPtr, value, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Append multiple values at once. It's more efficient than multiple
      `append` and `append_null` calls.
  
      Params:
        values = The array of
            the number of milliseconds since UNIX epoch in signed 64bit integer.
        isValids = The array of
            boolean that shows whether the Nth value is valid or not. If the
            Nth `is_valids` is true, the Nth `values` is valid value. Otherwise
            the Nth value is null value.
      Returns: true on success, false if there was an error.
      Throws: [ErrorWrap]
  */
  bool appendValues(long[] values, bool[] isValids = null)
  {
    bool _retval;
    long _valuesLength;
    if (values)
      _valuesLength = cast(long)values.length;

    auto _values = cast(long*)values.ptr;
    long _isValidsLength;
    if (isValids)
      _isValidsLength = cast(long)isValids.length;

    auto _isValids_arr = new gboolean[](isValids.length);
    auto _isValids = _isValids_arr.ptr;
    foreach (i, b; isValids) _isValids[i] = cast(gboolean)b;
    GError *_err;
    _retval = cast(bool)garrow_date64_array_builder_append_values(cast(GArrowDate64ArrayBuilder*)this._cPtr, _values, _valuesLength, _isValids, _isValidsLength, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow25.date64_array_builder.Date64ArrayBuilder]
class Date64ArrayBuilderGidBuilderImpl(T) : gid_apache.arrow25.array_builder.ArrayBuilderGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow25.date64_array_builder.Date64ArrayBuilder]
final class Date64ArrayBuilderGidBuilder : Date64ArrayBuilderGidBuilderImpl!Date64ArrayBuilderGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  Date64ArrayBuilder build() nothrow
  {
    return new Date64ArrayBuilder(cast(void*)createGObject(Date64ArrayBuilder._getGType), Yes.Take);
  }
}
