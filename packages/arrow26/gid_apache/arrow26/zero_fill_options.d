/// Module for [ZeroFillOptions] class
module gid_apache.arrow26.zero_fill_options;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow26.c.functions;
import gid_apache.arrow26.c.types;
import gid_apache.arrow26.function_options;
import gid_apache.arrow26.types;

/** */
@gidGir("ZeroFillOptions", "ZeroFillOptionsClass")
class ZeroFillOptions : gid_apache.arrow26.function_options.FunctionOptions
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
    return cast(void function())garrow_zero_fill_options_get_type != &gidSymbolNotFound ? garrow_zero_fill_options_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowZeroFillOptions";
  }

  /** Returns `this`, for use in `with` statements. */
  override ZeroFillOptions self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow26.zero_fill_options.ZeroFillOptions]
      Returns: New builder object
  */
  static ZeroFillOptionsGidBuilder builder() nothrow
  {
    return new ZeroFillOptionsGidBuilder;
  }

  /**
      Get `padding` property.
      Returns: What to pad the string with. Should be one codepoint (Unicode).
  */
  @property string padding() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(string)("padding");
  }

  /**
      Set `padding` property.
      Params:
        propval = What to pad the string with. Should be one codepoint (Unicode).
  */
  @property void padding(string propval) nothrow
  {
    gid.gobject2.object.ObjectWrap.setProperty!(string)("padding", propval);
  }

  /**
      Get `width` property.
      Returns: The desired string length.
  */
  @property long width() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(long)("width");
  }

  /**
      Set `width` property.
      Params:
        propval = The desired string length.
  */
  @property void width(long propval) nothrow
  {
    gid.gobject2.object.ObjectWrap.setProperty!(long)("width", propval);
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
      GArrowZeroFillOptions* _cretval;
      _cretval = garrow_zero_fill_options_new();
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow26.zero_fill_options.ZeroFillOptions]
class ZeroFillOptionsGidBuilderImpl(T) : gid_apache.arrow26.function_options.FunctionOptionsGidBuilderImpl!T
{

  /**
      Set `padding` property.
      Params:
        propval = What to pad the string with. Should be one codepoint (Unicode).
      Returns: Builder instance for fluent chaining
  */
  T padding(string propval) nothrow
  {
    return setProperty("padding", propval);
  }

  /**
      Set `width` property.
      Params:
        propval = The desired string length.
      Returns: Builder instance for fluent chaining
  */
  T width(long propval) nothrow
  {
    return setProperty("width", propval);
  }
}

/// Fluent builder for [gid_apache.arrow26.zero_fill_options.ZeroFillOptions]
final class ZeroFillOptionsGidBuilder : ZeroFillOptionsGidBuilderImpl!ZeroFillOptionsGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  ZeroFillOptions build() nothrow
  {
    return new ZeroFillOptions(cast(void*)createGObject(ZeroFillOptions._getGType), Yes.Take);
  }
}
