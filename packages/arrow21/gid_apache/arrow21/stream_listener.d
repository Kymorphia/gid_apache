/// Module for [StreamListener] class
module gid_apache.arrow21.stream_listener;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow21.c.functions;
import gid_apache.arrow21.c.types;
import gid_apache.arrow21.record_batch;
import gid_apache.arrow21.schema;
import gid_apache.arrow21.types;

/** */
@gidGir("StreamListener", "StreamListenerClass")
class StreamListener : gid.gobject2.object.ObjectWrap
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
    return cast(void function())garrow_stream_listener_get_type != &gidSymbolNotFound ? garrow_stream_listener_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowStreamListener";
  }

  /** Returns `this`, for use in `with` statements. */
  override StreamListener self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow21.stream_listener.StreamListener]
      Returns: New builder object
  */
  static StreamListenerGidBuilder builder() nothrow
  {
    return new StreamListenerGidBuilder;
  }

  /**
      Processes an EOS event.
      Returns: true on success, false on error.
      Throws: [ErrorWrap]
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncOnEos` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected bool vfuncOnEos()
  {
    auto _klass = cast(GArrowStreamListenerClass*)_vfuncClass;
    if (!_klass.onEos)
      return typeof(return).init;

    bool _retval;
    GError *_err;
    _retval = cast(bool)_klass.onEos(cast(GArrowStreamListener*)this._cPtr, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Processes a decoded record batch.
  
      Params:
        recordBatch = A decoded #GArrowRecordBatch.
        metadata = A decoded metadata.
      Returns: true on success, false on error.
      Throws: [ErrorWrap]
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncOnRecordBatchDecoded` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected bool vfuncOnRecordBatchDecoded(gid_apache.arrow21.record_batch.RecordBatch recordBatch, string[string] metadata = null)
  {
    auto _klass = cast(GArrowStreamListenerClass*)_vfuncClass;
    if (!_klass.onRecordBatchDecoded)
      return typeof(return).init;

    bool _retval;
    auto _metadata = gHashTableFromD!(string, string)(metadata);
    scope(exit) containerFree!(GHashTable*, string, GidOwnership.None)(_metadata);
    GError *_err;
    _retval = cast(bool)_klass.onRecordBatchDecoded(cast(GArrowStreamListener*)this._cPtr, recordBatch ? cast(GArrowRecordBatch*)recordBatch._cPtr(No.Dup) : null, _metadata, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Processes a decoded schema.
  
      Params:
        schema = A decoded #GArrowSchema.
        filteredSchema = A decoded #GArrowSchema that only has read fields.
      Returns: true on success, false on error.
      Throws: [ErrorWrap]
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncOnSchemaDecoded` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected bool vfuncOnSchemaDecoded(gid_apache.arrow21.schema.Schema schema, gid_apache.arrow21.schema.Schema filteredSchema)
  {
    auto _klass = cast(GArrowStreamListenerClass*)_vfuncClass;
    if (!_klass.onSchemaDecoded)
      return typeof(return).init;

    bool _retval;
    GError *_err;
    _retval = cast(bool)_klass.onSchemaDecoded(cast(GArrowStreamListener*)this._cPtr, schema ? cast(GArrowSchema*)schema._cPtr(No.Dup) : null, filteredSchema ? cast(GArrowSchema*)filteredSchema._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Processes an EOS event.
      Returns: true on success, false on error.
      Throws: [ErrorWrap]
  */
  bool onEos()
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)garrow_stream_listener_on_eos(cast(GArrowStreamListener*)this._cPtr, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Processes a decoded record batch.
  
      Params:
        recordBatch = A decoded #GArrowRecordBatch.
        metadata = A decoded metadata.
      Returns: true on success, false on error.
      Throws: [ErrorWrap]
  */
  bool onRecordBatchDecoded(gid_apache.arrow21.record_batch.RecordBatch recordBatch, string[string] metadata = null)
  {
    bool _retval;
    auto _metadata = gHashTableFromD!(string, string)(metadata);
    scope(exit) containerFree!(GHashTable*, string, GidOwnership.None)(_metadata);
    GError *_err;
    _retval = cast(bool)garrow_stream_listener_on_record_batch_decoded(cast(GArrowStreamListener*)this._cPtr, recordBatch ? cast(GArrowRecordBatch*)recordBatch._cPtr(No.Dup) : null, _metadata, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Processes a decoded schema.
  
      Params:
        schema = A decoded #GArrowSchema.
        filteredSchema = A decoded #GArrowSchema that only has read fields.
      Returns: true on success, false on error.
      Throws: [ErrorWrap]
  */
  bool onSchemaDecoded(gid_apache.arrow21.schema.Schema schema, gid_apache.arrow21.schema.Schema filteredSchema)
  {
    bool _retval;
    GError *_err;
    _retval = cast(bool)garrow_stream_listener_on_schema_decoded(cast(GArrowStreamListener*)this._cPtr, schema ? cast(GArrowSchema*)schema._cPtr(No.Dup) : null, filteredSchema ? cast(GArrowSchema*)filteredSchema._cPtr(No.Dup) : null, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /**
      Install the C virtual method trampolines of the vfunc methods which a D class overrides, in the class structure of
      its GType (DiG, see gid.gobject2.object.DigSubclass). Overrides of ancestor class vfunc methods are also
      installed. Overriding a vfunc method which has no trampoline is a compile error.
      Params:
        T = D class derived from StreamListener
        klass = Class structure of the GType registered for T
  */
  static void _installVfuncs(T)(void* klass) nothrow
  {
    static assert(is(T : gid_apache.arrow21.stream_listener.StreamListener), T.stringof ~ " is not derived from gid_apache.arrow21.stream_listener.StreamListener");

    gid.gobject2.object.ObjectWrap._installVfuncs!T(klass);

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncOnEos", true)[0]) == gid_apache.arrow21.stream_listener.StreamListener))
      _installVfunc(klass, "on_eos");

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncOnRecordBatchDecoded", true)[0]) == gid_apache.arrow21.stream_listener.StreamListener))
      _installVfunc(klass, "on_record_batch_decoded");

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncOnSchemaDecoded", true)[0]) == gid_apache.arrow21.stream_listener.StreamListener))
      _installVfunc(klass, "on_schema_decoded");
  }

  private static void _installVfunc(void* klass, string vfunc) nothrow
  {
    auto _klass = cast(GArrowStreamListenerClass*)klass;

    switch (vfunc)
    {
      case "on_eos":
      {
        static extern(C) gboolean _vfuncOnEosTramp(GArrowStreamListener* listener, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrow21.stream_listener.StreamListener)(cast(void*)listener);
          if (!_obj)
          {
            auto _klass = cast(GArrowStreamListenerClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)listener);
            if (_klass.onEos)
              return (cast(typeof(&_vfuncOnEosTramp))_klass.onEos)(listener, _err);
            return typeof(return).init;
          }

          bool _dretval;

          try
          {
            _dretval = _obj.vfuncOnEos();
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
          auto _retval = cast(gboolean)_dretval;

          return _retval;
        }

        _klass.onEos = cast(typeof(_klass.onEos))&_vfuncOnEosTramp;
        break;
      }
      case "on_record_batch_decoded":
      {
        static extern(C) gboolean _vfuncOnRecordBatchDecodedTramp(GArrowStreamListener* listener, GArrowRecordBatch* recordBatch, GHashTable* metadata, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrow21.stream_listener.StreamListener)(cast(void*)listener);
          if (!_obj)
          {
            auto _klass = cast(GArrowStreamListenerClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)listener);
            if (_klass.onRecordBatchDecoded)
              return (cast(typeof(&_vfuncOnRecordBatchDecodedTramp))_klass.onRecordBatchDecoded)(listener, recordBatch, metadata, _err);
            return typeof(return).init;
          }

          bool _dretval;
          auto _metadata = gHashTableToD!(string, string, GidOwnership.None)(metadata);

          try
          {
            _dretval = _obj.vfuncOnRecordBatchDecoded(gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow21.record_batch.RecordBatch)(cast(void*)recordBatch, No.Take), _metadata);
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
          auto _retval = cast(gboolean)_dretval;

          return _retval;
        }

        _klass.onRecordBatchDecoded = cast(typeof(_klass.onRecordBatchDecoded))&_vfuncOnRecordBatchDecodedTramp;
        break;
      }
      case "on_schema_decoded":
      {
        static extern(C) gboolean _vfuncOnSchemaDecodedTramp(GArrowStreamListener* listener, GArrowSchema* schema, GArrowSchema* filteredSchema, GError** _err) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrow21.stream_listener.StreamListener)(cast(void*)listener);
          if (!_obj)
          {
            auto _klass = cast(GArrowStreamListenerClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)listener);
            if (_klass.onSchemaDecoded)
              return (cast(typeof(&_vfuncOnSchemaDecodedTramp))_klass.onSchemaDecoded)(listener, schema, filteredSchema, _err);
            return typeof(return).init;
          }

          bool _dretval;

          try
          {
            _dretval = _obj.vfuncOnSchemaDecoded(gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow21.schema.Schema)(cast(void*)schema, No.Take), gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow21.schema.Schema)(cast(void*)filteredSchema, No.Take));
          }
          catch (Exception e)
          {
            gidExceptionToGError(e, _err);
          }
          auto _retval = cast(gboolean)_dretval;

          return _retval;
        }

        _klass.onSchemaDecoded = cast(typeof(_klass.onSchemaDecoded))&_vfuncOnSchemaDecodedTramp;
        break;
      }
      default:
      break;
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow21.stream_listener.StreamListener]
class StreamListenerGidBuilderImpl(T) : gid.gobject2.object.ObjectWrapGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow21.stream_listener.StreamListener]
final class StreamListenerGidBuilder : StreamListenerGidBuilderImpl!StreamListenerGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  StreamListener build() nothrow
  {
    return new StreamListener(cast(void*)createGObject(StreamListener._getGType), Yes.Take);
  }
}
