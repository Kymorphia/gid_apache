/// Module for [CallOptions] class
module gid_apache.arrowflight24.call_options;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrowflight24.c.functions;
import gid_apache.arrowflight24.c.types;
import gid_apache.arrowflight24.types;

/** */
@gidGir("CallOptions", "CallOptionsClass")
class CallOptions : gid.gobject2.object.ObjectWrap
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
    return cast(void function())gaflight_call_options_get_type != &gidSymbolNotFound ? gaflight_call_options_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GAFlightCallOptions";
  }

  /** Returns `this`, for use in `with` statements. */
  override CallOptions self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrowflight24.call_options.CallOptions]
      Returns: New builder object
  */
  static CallOptionsGidBuilder builder() nothrow
  {
    return new CallOptionsGidBuilder;
  }

  /**
      Get `timeout` property.
      Returns: An optional timeout for this call. Negative durations mean an
        implementation-defined default behavior will be used
        instead. This is the default value.
  */
  @property double timeout() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(double)("timeout");
  }

  /**
      Set `timeout` property.
      Params:
        propval = An optional timeout for this call. Negative durations mean an
          implementation-defined default behavior will be used
          instead. This is the default value.
  */
  @property void timeout(double propval) nothrow
  {
    gid.gobject2.object.ObjectWrap.setProperty!(double)("timeout", propval);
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
      GAFlightCallOptions* _cretval;
      _cretval = gaflight_call_options_new();
      this(_cretval, Yes.Take);
    }
  }

  /**
      Add a header.
  
      Params:
        name = A header name.
        value = A header value.
  */
  void addHeader(string name, string value) nothrow
  {
    const(char)* _name = name.toCString!(No.Malloc, No.Nullable);
    const(char)* _value = value.toCString!(No.Malloc, No.Nullable);
    gaflight_call_options_add_header(cast(GAFlightCallOptions*)this._cPtr, _name, _value);
  }

  /**
      Clear all headers.
  */
  void clearHeaders() nothrow
  {
    gaflight_call_options_clear_headers(cast(GAFlightCallOptions*)this._cPtr);
  }

  /**
      Iterates over all headers in the options.
  
      Params:
        func = The user's callback function.
  */
  void foreachHeader(gid_apache.arrowflight24.types.HeaderFunc func) nothrow
  {
    extern(C) void _funcCallback(const(char)* name, const(char)* value, void* userData) nothrow
    {
      gidAttachThread();
      auto _dlg = cast(gid_apache.arrowflight24.types.HeaderFunc*)userData;
      string _name = name.fromCString!(No.Free);
      string _value = value.fromCString!(No.Free);

      try
      {
        (*_dlg)(_name, _value);
      }
      catch (Exception e)
      {
        gidInvokeCallbackExceptionHandler(e, "gid_apache.arrowflight24.types.HeaderFunc");
      }
    }
    auto _funcCB = func ? &_funcCallback : null;
    auto _func = func ? cast(void*)&(func) : null;
    gaflight_call_options_foreach_header(cast(GAFlightCallOptions*)this._cPtr, _funcCB, _func);
  }
}

/// Fluent builder implementation template for [gid_apache.arrowflight24.call_options.CallOptions]
class CallOptionsGidBuilderImpl(T) : gid.gobject2.object.ObjectWrapGidBuilderImpl!T
{

  /**
      Set `timeout` property.
      Params:
        propval = An optional timeout for this call. Negative durations mean an
          implementation-defined default behavior will be used
          instead. This is the default value.
      Returns: Builder instance for fluent chaining
  */
  T timeout(double propval) nothrow
  {
    return setProperty("timeout", propval);
  }
}

/// Fluent builder for [gid_apache.arrowflight24.call_options.CallOptions]
final class CallOptionsGidBuilder : CallOptionsGidBuilderImpl!CallOptionsGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  CallOptions build() nothrow
  {
    return new CallOptions(cast(void*)createGObject(CallOptions._getGType), Yes.Take);
  }
}
