/// Module for [ServerCustomAuthHandler] class
module gid_apache.arrowflight26.server_custom_auth_handler;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.bytes;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrowflight26.c.functions;
import gid_apache.arrowflight26.c.types;
import gid_apache.arrowflight26.server_auth_handler;
import gid_apache.arrowflight26.server_auth_reader;
import gid_apache.arrowflight26.server_auth_sender;
import gid_apache.arrowflight26.server_call_context;
import gid_apache.arrowflight26.types;

/** */
@gidGir("ServerCustomAuthHandler", "ServerCustomAuthHandlerClass")
class ServerCustomAuthHandler : gid_apache.arrowflight26.server_auth_handler.ServerAuthHandler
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
    return cast(void function())gaflight_server_custom_auth_handler_get_type != &gidSymbolNotFound ? gaflight_server_custom_auth_handler_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GAFlightServerCustomAuthHandler";
  }

  /** Returns `this`, for use in `with` statements. */
  override ServerCustomAuthHandler self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrowflight26.server_custom_auth_handler.ServerCustomAuthHandler]
      Returns: New builder object
  */
  static ServerCustomAuthHandlerGidBuilder builder() nothrow
  {
    return new ServerCustomAuthHandlerGidBuilder;
  }

  /**
      Authenticates the client on initial connection. The server can send
      and read responses from the client at any time.
  
      Params:
        context = A #GAFlightServerCallContext.
        sender = A #GAFlightServerAuthSender.
        reader = A #GAFlightServerAuthReader.
      Throws: [ErrorWrap]
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncAuthenticate` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected void vfuncAuthenticate(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid_apache.arrowflight26.server_auth_sender.ServerAuthSender sender, gid_apache.arrowflight26.server_auth_reader.ServerAuthReader reader)
  {
    auto _klass = cast(GAFlightServerCustomAuthHandlerClass*)_vfuncClass;
    if (!_klass.authenticate)
      return;

    GError *_err;
    _klass.authenticate(cast(GAFlightServerCustomAuthHandler*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, sender ? cast(GAFlightServerAuthSender*)sender._cPtr(No.Dup) : null, reader ? cast(GAFlightServerAuthReader*)reader._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
  }

  /**
      Validates a per-call client token.
  
      Params:
        context = A #GAFlightServerCallContext.
        token = The client token. May be the empty string if the client does not
            provide a token. (modified in place, changes are seen by the caller)
      Returns: The identity of the peer, if
          this authentication method supports it.
      Throws: [ErrorWrap]
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncIsValid` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected gid.glib2.bytes.Bytes vfuncIsValid(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid.glib2.bytes.Bytes token)
  {
    auto _klass = cast(GAFlightServerCustomAuthHandlerClass*)_vfuncClass;
    if (!_klass.isValid)
      return typeof(return).init;

    GBytes* _cretval;
    GError *_err;
    _cretval = _klass.isValid(cast(GAFlightServerCustomAuthHandler*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, token ? cast(GBytes*)token._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    auto _retval = _cretval ? new gid.glib2.bytes.Bytes(cast(void*)_cretval, Yes.Take) : null;
    return _retval;
  }

  /**
      Authenticates the client on initial connection. The server can send
      and read responses from the client at any time.
  
      Params:
        context = A #GAFlightServerCallContext.
        sender = A #GAFlightServerAuthSender.
        reader = A #GAFlightServerAuthReader.
      Throws: [ErrorWrap]
  */
  void authenticate(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid_apache.arrowflight26.server_auth_sender.ServerAuthSender sender, gid_apache.arrowflight26.server_auth_reader.ServerAuthReader reader)
  {
    GError *_err;
    gaflight_server_custom_auth_handler_authenticate(cast(GAFlightServerCustomAuthHandler*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, sender ? cast(GAFlightServerAuthSender*)sender._cPtr(No.Dup) : null, reader ? cast(GAFlightServerAuthReader*)reader._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
  }

  /**
      Validates a per-call client token.
  
      Params:
        context = A #GAFlightServerCallContext.
        token = The client token. May be the empty string if the client does not
            provide a token.
      Returns: The identity of the peer, if
          this authentication method supports it.
      Throws: [ErrorWrap]
  */
  gid.glib2.bytes.Bytes isValid(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid.glib2.bytes.Bytes token)
  {
    GBytes* _cretval;
    GError *_err;
    _cretval = gaflight_server_custom_auth_handler_is_valid(cast(GAFlightServerCustomAuthHandler*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, token ? cast(GBytes*)token._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    auto _retval = _cretval ? new gid.glib2.bytes.Bytes(cast(void*)_cretval, Yes.Take) : null;
    return _retval;
  }

  /**
      Install the C virtual method trampolines of the vfunc methods which a D class overrides, in the class structure of
      its GType (DiG, see gid.gobject2.object.DigSubclass). Overrides of ancestor class vfunc methods are also
      installed. Overriding a vfunc method which has no trampoline is a compile error.
      Params:
        T = D class derived from ServerCustomAuthHandler
        klass = Class structure of the GType registered for T
  */
  static void _installVfuncs(T)(void* klass) nothrow
  {
    static assert(is(T : gid_apache.arrowflight26.server_custom_auth_handler.ServerCustomAuthHandler), T.stringof ~ " is not derived from gid_apache.arrowflight26.server_custom_auth_handler.ServerCustomAuthHandler");

    gid.gobject2.object.ObjectWrap._installVfuncs!T(klass);

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncAuthenticate", true)[0]) == gid_apache.arrowflight26.server_custom_auth_handler.ServerCustomAuthHandler))
      _installVfunc(klass, "authenticate");

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncIsValid", true)[0]) == gid_apache.arrowflight26.server_custom_auth_handler.ServerCustomAuthHandler))
      _installVfunc(klass, "is_valid");
  }

  private static void _installVfunc(void* klass, string vfunc) nothrow
  {
    auto _klass = cast(GAFlightServerCustomAuthHandlerClass*)klass;

    switch (vfunc)
    {
      case "authenticate":
      {
        static extern(C) void _vfuncAuthenticateTramp(GAFlightServerCustomAuthHandler* handler, GAFlightServerCallContext* context, GAFlightServerAuthSender* sender, GAFlightServerAuthReader* reader, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrowflight26.server_custom_auth_handler.ServerCustomAuthHandler)(cast(void*)handler);
          if (!_obj)
          {
            auto _klass = cast(GAFlightServerCustomAuthHandlerClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)handler);
            if (_klass.authenticate)
              return (cast(typeof(&_vfuncAuthenticateTramp))_klass.authenticate)(handler, context, sender, reader, _err);
            return;
          }

          try
          {
            _obj.vfuncAuthenticate(gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.server_call_context.ServerCallContext)(cast(void*)context, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.server_auth_sender.ServerAuthSender)(cast(void*)sender, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.server_auth_reader.ServerAuthReader)(cast(void*)reader, No.Take));
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
        }

        _klass.authenticate = cast(typeof(_klass.authenticate))&_vfuncAuthenticateTramp;
        break;
      }
      case "is_valid":
      {
        static extern(C) GBytes* _vfuncIsValidTramp(GAFlightServerCustomAuthHandler* handler, GAFlightServerCallContext* context, GBytes* token, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrowflight26.server_custom_auth_handler.ServerCustomAuthHandler)(cast(void*)handler);
          if (!_obj)
          {
            auto _klass = cast(GAFlightServerCustomAuthHandlerClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)handler);
            if (_klass.isValid)
              return (cast(typeof(&_vfuncIsValidTramp))_klass.isValid)(handler, context, token, _err);
            return typeof(return).init;
          }

          gid.glib2.bytes.Bytes _dretval;
          auto _token = token ? new gid.glib2.bytes.Bytes(cast(void*)token, Yes.Take)._cBorrow : null;

          try
          {
            _dretval = _obj.vfuncIsValid(gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.server_call_context.ServerCallContext)(cast(void*)context, No.Take), _token);
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
          auto _retval = _dretval ? cast(GBytes*)_dretval._cPtr(Yes.Dup) : null;
          if (_token)
            _token._cUnborrow;

          return _retval;
        }

        _klass.isValid = cast(typeof(_klass.isValid))&_vfuncIsValidTramp;
        break;
      }
      default:
      break;
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrowflight26.server_custom_auth_handler.ServerCustomAuthHandler]
class ServerCustomAuthHandlerGidBuilderImpl(T) : gid_apache.arrowflight26.server_auth_handler.ServerAuthHandlerGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrowflight26.server_custom_auth_handler.ServerCustomAuthHandler]
final class ServerCustomAuthHandlerGidBuilder : ServerCustomAuthHandlerGidBuilderImpl!ServerCustomAuthHandlerGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  ServerCustomAuthHandler build() nothrow
  {
    return new ServerCustomAuthHandler(cast(void*)createGObject(ServerCustomAuthHandler._getGType), Yes.Take);
  }
}
