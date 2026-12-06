/// Module for [Server] class
module gid_apache.arrowflight26.server;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrowflight26.c.functions;
import gid_apache.arrowflight26.c.types;
import gid_apache.arrowflight26.criteria;
import gid_apache.arrowflight26.data_stream;
import gid_apache.arrowflight26.descriptor;
import gid_apache.arrowflight26.info;
import gid_apache.arrowflight26.message_reader;
import gid_apache.arrowflight26.metadata_writer;
import gid_apache.arrowflight26.servable;
import gid_apache.arrowflight26.servable_mixin;
import gid_apache.arrowflight26.server_call_context;
import gid_apache.arrowflight26.server_options;
import gid_apache.arrowflight26.ticket;
import gid_apache.arrowflight26.types;

/** */
@gidGir("Server", "ServerClass")
class Server : gid.gobject2.object.ObjectWrap, gid_apache.arrowflight26.servable.Servable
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
    return cast(void function())gaflight_server_get_type != &gidSymbolNotFound ? gaflight_server_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GAFlightServer";
  }

  /** Returns `this`, for use in `with` statements. */
  override Server self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrowflight26.server.Server]
      Returns: New builder object
  */
  static ServerGidBuilder builder() nothrow
  {
    return new ServerGidBuilder;
  }

  /**
      Get `options` property.
      Returns: The options used in this server.
  */
  @property gid_apache.arrowflight26.server_options.ServerOptions options() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(gid_apache.arrowflight26.server_options.ServerOptions)("options");
  }

  mixin ServableT!();

  /**
      A virtual function to implement `DoGet` API.
  
      Params:
        context = A #GAFlightServerCallContext.
        ticket = A #GAFlightTicket.
      Returns: #GAFlightDataStream on success, null on error.
      Throws: [ErrorWrap]
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncDoGet` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected gid_apache.arrowflight26.data_stream.DataStream vfuncDoGet(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid_apache.arrowflight26.ticket.Ticket ticket)
  {
    auto _klass = cast(GAFlightServerClass*)_vfuncClass;
    if (!_klass.doGet)
      return typeof(return).init;

    GAFlightDataStream* _cretval;
    GError *_err;
    _cretval = _klass.doGet(cast(GAFlightServer*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, ticket ? cast(GAFlightTicket*)ticket._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.data_stream.DataStream)(cast(GAFlightDataStream*)_cretval, Yes.Take);
    return _retval;
  }

  /**
      Processes a stream of IPC payloads sent from a client.
  
      Params:
        context = A #GAFlightServerCallContext.
        reader = A #GAFlightMessageReader.
        writer = A #GAFlightMetadataWriter.
      Returns: true on success, false on error.
      Throws: [ErrorWrap]
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncDoPut` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected bool vfuncDoPut(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid_apache.arrowflight26.message_reader.MessageReader reader, gid_apache.arrowflight26.metadata_writer.MetadataWriter writer)
  {
    auto _klass = cast(GAFlightServerClass*)_vfuncClass;
    if (!_klass.doPut)
      return typeof(return).init;

    bool _retval;
    GError *_err;
    _retval = cast(bool)_klass.doPut(cast(GAFlightServer*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, reader ? cast(GAFlightMessageReader*)reader._cPtr(No.Dup) : null, writer ? cast(GAFlightMetadataWriter*)writer._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /** */
  protected gid_apache.arrowflight26.info.Info vfuncGetFlightInfo(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid_apache.arrowflight26.descriptor.Descriptor request)
  {
    auto _klass = cast(GAFlightServerClass*)_vfuncClass;
    if (!_klass.getFlightInfo)
      return typeof(return).init;

    GAFlightInfo* _cretval;
    GError *_err;
    _cretval = _klass.getFlightInfo(cast(GAFlightServer*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, request ? cast(GAFlightDescriptor*)request._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.info.Info)(cast(GAFlightInfo*)_cretval, Yes.Take);
    return _retval;
  }

  /**
      A virtual function to implement `ListFlights` API.
  
      Params:
        context = A #GAFlightServerCallContext.
        criteria = A #GAFlightCriteria.
      Returns: #GList of #GAFlightInfo on success, null on error.
      Throws: [ErrorWrap]
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncListFlights` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected gid_apache.arrowflight26.info.Info[] vfuncListFlights(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid_apache.arrowflight26.criteria.Criteria criteria = null)
  {
    auto _klass = cast(GAFlightServerClass*)_vfuncClass;
    if (!_klass.listFlights)
      return typeof(return).init;

    GList* _cretval;
    GError *_err;
    _cretval = _klass.listFlights(cast(GAFlightServer*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, criteria ? cast(GAFlightCriteria*)criteria._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    auto _retval = gListToD!(gid_apache.arrowflight26.info.Info, GidOwnership.Full)(cast(GList*)_cretval);
    return _retval;
  }

  /** */
  gid_apache.arrowflight26.data_stream.DataStream doGet(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid_apache.arrowflight26.ticket.Ticket ticket)
  {
    GAFlightDataStream* _cretval;
    GError *_err;
    _cretval = gaflight_server_do_get(cast(GAFlightServer*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, ticket ? cast(GAFlightTicket*)ticket._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.data_stream.DataStream)(cast(GAFlightDataStream*)_cretval, Yes.Take);
    return _retval;
  }

  /**
      Processes a stream of IPC payloads sent from a client.
  
      Params:
        context = A #GAFlightServerCallContext.
        reader = A #GAFlightMessageReader.
        writer = A #GAFlightMetadataWriter.
      Returns: true on success, false on error.
      Throws: [ErrorWrap]
  */
  bool doPut(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid_apache.arrowflight26.message_reader.MessageReader reader, gid_apache.arrowflight26.metadata_writer.MetadataWriter writer)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)gaflight_server_do_put(cast(GAFlightServer*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, reader ? cast(GAFlightMessageReader*)reader._cPtr(No.Dup) : null, writer ? cast(GAFlightMetadataWriter*)writer._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /** */
  gid_apache.arrowflight26.info.Info getFlightInfo(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid_apache.arrowflight26.descriptor.Descriptor request)
  {
    GAFlightInfo* _cretval;
    GError *_err;
    _cretval = gaflight_server_get_flight_info(cast(GAFlightServer*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, request ? cast(GAFlightDescriptor*)request._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.info.Info)(cast(GAFlightInfo*)_cretval, Yes.Take);
    return _retval;
  }

  /** */
  int getPort() nothrow
  {
    int _retval;
    _retval = gaflight_server_get_port(cast(GAFlightServer*)this._cPtr);
    return _retval;
  }

  /** */
  gid_apache.arrowflight26.info.Info[] listFlights(gid_apache.arrowflight26.server_call_context.ServerCallContext context, gid_apache.arrowflight26.criteria.Criteria criteria = null)
  {
    GList* _cretval;
    GError *_err;
    _cretval = gaflight_server_list_flights(cast(GAFlightServer*)this._cPtr, context ? cast(GAFlightServerCallContext*)context._cPtr(No.Dup) : null, criteria ? cast(GAFlightCriteria*)criteria._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    auto _retval = gListToD!(gid_apache.arrowflight26.info.Info, GidOwnership.Full)(cast(GList*)_cretval);
    return _retval;
  }

  /** */
  bool listen(gid_apache.arrowflight26.server_options.ServerOptions options)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)gaflight_server_listen(cast(GAFlightServer*)this._cPtr, options ? cast(GAFlightServerOptions*)options._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Shuts down the serve. This function can be called from signal
      handler or another thread.
      Returns: true on success, false on error.
      Throws: [ErrorWrap]
  */
  bool shutdown()
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)gaflight_server_shutdown(cast(GAFlightServer*)this._cPtr, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /** */
  bool wait()
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)gaflight_server_wait(cast(GAFlightServer*)this._cPtr, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Install the C virtual method trampolines of the vfunc methods which a D class overrides, in the class structure of
      its GType (DiG, see gid.gobject2.object.DigSubclass). Overrides of ancestor class vfunc methods are also
      installed. Overriding a vfunc method which has no trampoline is a compile error.
      Params:
        T = D class derived from Server
        klass = Class structure of the GType registered for T
  */
  static void _installVfuncs(T)(void* klass) nothrow
  {
    static assert(is(T : gid_apache.arrowflight26.server.Server), T.stringof ~ " is not derived from gid_apache.arrowflight26.server.Server");

    gid.gobject2.object.ObjectWrap._installVfuncs!T(klass);

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncDoGet", true)[0]) == gid_apache.arrowflight26.server.Server))
      _installVfunc(klass, "do_get");

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncDoPut", true)[0]) == gid_apache.arrowflight26.server.Server))
      _installVfunc(klass, "do_put");

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncGetFlightInfo", true)[0]) == gid_apache.arrowflight26.server.Server))
      _installVfunc(klass, "get_flight_info");

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncListFlights", true)[0]) == gid_apache.arrowflight26.server.Server))
      _installVfunc(klass, "list_flights");
  }

  private static void _installVfunc(void* klass, string vfunc) nothrow
  {
    auto _klass = cast(GAFlightServerClass*)klass;

    switch (vfunc)
    {
      case "do_get":
      {
        static extern(C) GAFlightDataStream* _vfuncDoGetTramp(GAFlightServer* server, GAFlightServerCallContext* context, GAFlightTicket* ticket, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrowflight26.server.Server)(cast(void*)server);
          if (!_obj)
          {
            auto _klass = cast(GAFlightServerClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)server);
            if (_klass.doGet)
              return (cast(typeof(&_vfuncDoGetTramp))_klass.doGet)(server, context, ticket, _err);
            return typeof(return).init;
          }

          gid_apache.arrowflight26.data_stream.DataStream _dretval;

          try
          {
            _dretval = _obj.vfuncDoGet(gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.server_call_context.ServerCallContext)(cast(void*)context, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.ticket.Ticket)(cast(void*)ticket, No.Take));
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
          auto _retval = _dretval ? cast(GAFlightDataStream*)_dretval._cPtr(Yes.Dup) : null;

          return _retval;
        }

        _klass.doGet = cast(typeof(_klass.doGet))&_vfuncDoGetTramp;
        break;
      }
      case "do_put":
      {
        static extern(C) gboolean _vfuncDoPutTramp(GAFlightServer* server, GAFlightServerCallContext* context, GAFlightMessageReader* reader, GAFlightMetadataWriter* writer, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrowflight26.server.Server)(cast(void*)server);
          if (!_obj)
          {
            auto _klass = cast(GAFlightServerClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)server);
            if (_klass.doPut)
              return (cast(typeof(&_vfuncDoPutTramp))_klass.doPut)(server, context, reader, writer, _err);
            return typeof(return).init;
          }

          bool _dretval;

          try
          {
            _dretval = _obj.vfuncDoPut(gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.server_call_context.ServerCallContext)(cast(void*)context, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.message_reader.MessageReader)(cast(void*)reader, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.metadata_writer.MetadataWriter)(cast(void*)writer, No.Take));
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
          auto _retval = cast(gboolean)_dretval;

          return _retval;
        }

        _klass.doPut = cast(typeof(_klass.doPut))&_vfuncDoPutTramp;
        break;
      }
      case "get_flight_info":
      {
        static extern(C) GAFlightInfo* _vfuncGetFlightInfoTramp(GAFlightServer* server, GAFlightServerCallContext* context, GAFlightDescriptor* request, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrowflight26.server.Server)(cast(void*)server);
          if (!_obj)
          {
            auto _klass = cast(GAFlightServerClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)server);
            if (_klass.getFlightInfo)
              return (cast(typeof(&_vfuncGetFlightInfoTramp))_klass.getFlightInfo)(server, context, request, _err);
            return typeof(return).init;
          }

          gid_apache.arrowflight26.info.Info _dretval;

          try
          {
            _dretval = _obj.vfuncGetFlightInfo(gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.server_call_context.ServerCallContext)(cast(void*)context, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.descriptor.Descriptor)(cast(void*)request, No.Take));
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
          auto _retval = _dretval ? cast(GAFlightInfo*)_dretval._cPtr(Yes.Dup) : null;

          return _retval;
        }

        _klass.getFlightInfo = cast(typeof(_klass.getFlightInfo))&_vfuncGetFlightInfoTramp;
        break;
      }
      case "list_flights":
      {
        static extern(C) GList* _vfuncListFlightsTramp(GAFlightServer* server, GAFlightServerCallContext* context, GAFlightCriteria* criteria, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrowflight26.server.Server)(cast(void*)server);
          if (!_obj)
          {
            auto _klass = cast(GAFlightServerClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)server);
            if (_klass.listFlights)
              return (cast(typeof(&_vfuncListFlightsTramp))_klass.listFlights)(server, context, criteria, _err);
            return typeof(return).init;
          }

          gid_apache.arrowflight26.info.Info[] _dretval;

          try
          {
            _dretval = _obj.vfuncListFlights(gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.server_call_context.ServerCallContext)(cast(void*)context, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight26.criteria.Criteria)(cast(void*)criteria, No.Take));
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
          auto _retval = gListFromD!(gid_apache.arrowflight26.info.Info)(_dretval);

          return _retval;
        }

        _klass.listFlights = cast(typeof(_klass.listFlights))&_vfuncListFlightsTramp;
        break;
      }
      default:
      break;
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrowflight26.server.Server]
class ServerGidBuilderImpl(T) : gid.gobject2.object.ObjectWrapGidBuilderImpl!T, gid_apache.arrowflight26.servable.ServableGidBuilderImpl!T
{

  mixin ServableGidBuilderT!();
}

/// Fluent builder for [gid_apache.arrowflight26.server.Server]
final class ServerGidBuilder : ServerGidBuilderImpl!ServerGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  Server build() nothrow
  {
    return new Server(cast(void*)createGObject(Server._getGType), Yes.Take);
  }
}
