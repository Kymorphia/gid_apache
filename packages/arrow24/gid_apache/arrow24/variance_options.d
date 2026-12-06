/// Module for [VarianceOptions] class
module gid_apache.arrow24.variance_options;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow24.c.functions;
import gid_apache.arrow24.c.types;
import gid_apache.arrow24.function_options;
import gid_apache.arrow24.types;

/** */
@gidGir("VarianceOptions", "VarianceOptionsClass")
class VarianceOptions : gid_apache.arrow24.function_options.FunctionOptions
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
    return cast(void function())garrow_variance_options_get_type != &gidSymbolNotFound ? garrow_variance_options_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowVarianceOptions";
  }

  /** Returns `this`, for use in `with` statements. */
  override VarianceOptions self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow24.variance_options.VarianceOptions]
      Returns: New builder object
  */
  static VarianceOptionsGidBuilder builder() nothrow
  {
    return new VarianceOptionsGidBuilder;
  }

  /**
      Get `ddof` property.
      Returns: The Delta Degrees of Freedom (ddof) to be used.
  */
  @property int ddof() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(int)("ddof");
  }

  /**
      Set `ddof` property.
      Params:
        propval = The Delta Degrees of Freedom (ddof) to be used.
  */
  @property void ddof(int propval) nothrow
  {
    gid.gobject2.object.ObjectWrap.setProperty!(int)("ddof", propval);
  }

  /**
      Get `minCount` property.
      Returns: If less than this many non-null values are observed, emit null.
  */
  @property uint minCount() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(uint)("min-count");
  }

  /**
      Set `minCount` property.
      Params:
        propval = If less than this many non-null values are observed, emit null.
  */
  @property void minCount(uint propval) nothrow
  {
    gid.gobject2.object.ObjectWrap.setProperty!(uint)("min-count", propval);
  }

  /**
      Get `skipNulls` property.
      Returns: Whether NULLs are skipped or not.
  */
  @property bool skipNulls() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(bool)("skip-nulls");
  }

  /**
      Set `skipNulls` property.
      Params:
        propval = Whether NULLs are skipped or not.
  */
  @property void skipNulls(bool propval) nothrow
  {
    gid.gobject2.object.ObjectWrap.setProperty!(bool)("skip-nulls", propval);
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
      GArrowVarianceOptions* _cretval;
      _cretval = garrow_variance_options_new();
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow24.variance_options.VarianceOptions]
class VarianceOptionsGidBuilderImpl(T) : gid_apache.arrow24.function_options.FunctionOptionsGidBuilderImpl!T
{

  /**
      Set `ddof` property.
      Params:
        propval = The Delta Degrees of Freedom (ddof) to be used.
      Returns: Builder instance for fluent chaining
  */
  T ddof(int propval) nothrow
  {
    return setProperty("ddof", propval);
  }

  /**
      Set `minCount` property.
      Params:
        propval = If less than this many non-null values are observed, emit null.
      Returns: Builder instance for fluent chaining
  */
  T minCount(uint propval) nothrow
  {
    return setProperty("min-count", propval);
  }

  /**
      Set `skipNulls` property.
      Params:
        propval = Whether NULLs are skipped or not.
      Returns: Builder instance for fluent chaining
  */
  T skipNulls(bool propval) nothrow
  {
    return setProperty("skip-nulls", propval);
  }
}

/// Fluent builder for [gid_apache.arrow24.variance_options.VarianceOptions]
final class VarianceOptionsGidBuilder : VarianceOptionsGidBuilderImpl!VarianceOptionsGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  VarianceOptions build() nothrow
  {
    return new VarianceOptions(cast(void*)createGObject(VarianceOptions._getGType), Yes.Take);
  }
}
