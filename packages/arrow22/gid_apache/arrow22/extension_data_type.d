/// Module for [ExtensionDataType] class
module gid_apache.arrow22.extension_data_type;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.bytes;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid.gobject2.types;
import gid_apache.arrow22.array;
import gid_apache.arrow22.c.functions;
import gid_apache.arrow22.c.types;
import gid_apache.arrow22.chunked_array;
import gid_apache.arrow22.data_type;
import gid_apache.arrow22.extension_array;
import gid_apache.arrow22.types;

/** */
@gidGir("ExtensionDataType", "ExtensionDataTypeClass")
class ExtensionDataType : gid_apache.arrow22.data_type.DataType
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
    return cast(void function())garrow_extension_data_type_get_type != &gidSymbolNotFound ? garrow_extension_data_type_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowExtensionDataType";
  }

  /** Returns `this`, for use in `with` statements. */
  override ExtensionDataType self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow22.extension_data_type.ExtensionDataType]
      Returns: New builder object
  */
  static ExtensionDataTypeGidBuilder builder() nothrow
  {
    return new ExtensionDataTypeGidBuilder;
  }

  /** */
  @property gid_apache.arrow22.data_type.DataType storageDataType() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(gid_apache.arrow22.data_type.DataType)("storage-data-type");
  }

  /**
      It must returns true only when the both data types equal, false
        otherwise.
  
      Params:
        otherDataType = 
      Returns: 
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncEqual` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected bool vfuncEqual(gid_apache.arrow22.extension_data_type.ExtensionDataType otherDataType)
  {
    auto _klass = cast(GArrowExtensionDataTypeClass*)_vfuncClass;
    if (!_klass.equal)
      return typeof(return).init;

    bool _retval;
    _retval = cast(bool)_klass.equal(cast(GArrowExtensionDataType*)this._cPtr, otherDataType ? cast(GArrowExtensionDataType*)otherDataType._cPtr(No.Dup) : null);
    return _retval;
  }

  /**
      It must returns #GType for corresponding extension array
        class.
      Returns: 
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncGetArrayGtype` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected gid.gobject2.types.GType vfuncGetArrayGtype()
  {
    auto _klass = cast(GArrowExtensionDataTypeClass*)_vfuncClass;
    if (!_klass.getArrayGtype)
      return typeof(return).init;

    gid.gobject2.types.GType _retval;
    _retval = _klass.getArrayGtype(cast(GArrowExtensionDataType*)this._cPtr);
    return _retval;
  }

  /**
      It must returns the name of this extension data type.
      Returns: The extension name of the type.
        
          It should be freed with [gid.glib2.global.gfree] when no longer needed.
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncGetExtensionName` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected string vfuncGetExtensionName()
  {
    auto _klass = cast(GArrowExtensionDataTypeClass*)_vfuncClass;
    if (!_klass.getExtensionName)
      return typeof(return).init;

    char* _cretval;
    _cretval = _klass.getExtensionName(cast(GArrowExtensionDataType*)this._cPtr);
    string _retval = (cast(const(char)*)_cretval).fromCString!(Yes.Free);
    return _retval;
  }

  /**
      It must returns a serialized data of this extension data type
        to deserialize later.
      Returns: 
  
      Virtual method: calls the C implementation of the object's class (or of the nearest C ancestor class of a
      D subclass type), use `super.vfuncSerialize` to chain up from an override.
      Overrides are installed in the class structure of the D subclass GType (see `gid.gobject2.object.DigSubclass`).
  */
  protected gid.glib2.bytes.Bytes vfuncSerialize()
  {
    auto _klass = cast(GArrowExtensionDataTypeClass*)_vfuncClass;
    if (!_klass.serialize)
      return typeof(return).init;

    GBytes* _cretval;
    _cretval = _klass.serialize(cast(GArrowExtensionDataType*)this._cPtr);
    auto _retval = _cretval ? new gid.glib2.bytes.Bytes(cast(void*)_cretval, Yes.Take) : null;
    return _retval;
  }

  /** */
  string getExtensionName() nothrow
  {
    char* _cretval;
    _cretval = garrow_extension_data_type_get_extension_name(cast(GArrowExtensionDataType*)this._cPtr);
    string _retval = (cast(const(char)*)_cretval).fromCString!(Yes.Free);
    return _retval;
  }

  /** */
  gid_apache.arrow22.extension_array.ExtensionArray wrapArray(gid_apache.arrow22.array.Array storage) nothrow
  {
    GArrowExtensionArray* _cretval;
    _cretval = garrow_extension_data_type_wrap_array(cast(GArrowExtensionDataType*)this._cPtr, storage ? cast(GArrowArray*)storage._cPtr(No.Dup) : null);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow22.extension_array.ExtensionArray)(cast(GArrowExtensionArray*)_cretval, Yes.Take);
    return _retval;
  }

  /** */
  gid_apache.arrow22.chunked_array.ChunkedArray wrapChunkedArray(gid_apache.arrow22.chunked_array.ChunkedArray storage) nothrow
  {
    GArrowChunkedArray* _cretval;
    _cretval = garrow_extension_data_type_wrap_chunked_array(cast(GArrowExtensionDataType*)this._cPtr, storage ? cast(GArrowChunkedArray*)storage._cPtr(No.Dup) : null);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow22.chunked_array.ChunkedArray)(cast(GArrowChunkedArray*)_cretval, Yes.Take);
    return _retval;
  }

  /**
      Install the C virtual method trampolines of the vfunc methods which a D class overrides, in the class structure of
      its GType (DiG, see gid.gobject2.object.DigSubclass). Overrides of ancestor class vfunc methods are also
      installed. Overriding a vfunc method which has no trampoline is a compile error.
      Params:
        T = D class derived from ExtensionDataType
        klass = Class structure of the GType registered for T
  */
  static void _installVfuncs(T)(void* klass) nothrow
  {
    static assert(is(T : gid_apache.arrow22.extension_data_type.ExtensionDataType), T.stringof ~ " is not derived from gid_apache.arrow22.extension_data_type.ExtensionDataType");

    gid.gobject2.object.ObjectWrap._installVfuncs!T(klass);

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncEqual", true)[0]) == gid_apache.arrow22.extension_data_type.ExtensionDataType))
      _installVfunc(klass, "equal");

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncGetArrayGtype", true)[0]) == gid_apache.arrow22.extension_data_type.ExtensionDataType))
      _installVfunc(klass, "get_array_gtype");

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncGetExtensionName", true)[0]) == gid_apache.arrow22.extension_data_type.ExtensionDataType))
      _installVfunc(klass, "get_extension_name");

    static if (!is(__traits(parent, __traits(getOverloads, T, "vfuncSerialize", true)[0]) == gid_apache.arrow22.extension_data_type.ExtensionDataType))
      _installVfunc(klass, "serialize");
  }

  private static void _installVfunc(void* klass, string vfunc) nothrow
  {
    auto _klass = cast(GArrowExtensionDataTypeClass*)klass;

    switch (vfunc)
    {
      case "equal":
      {
        static extern(C) gboolean _vfuncEqualTramp(GArrowExtensionDataType* dataType, GArrowExtensionDataType* otherDataType) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrow22.extension_data_type.ExtensionDataType)(cast(void*)dataType);
          if (!_obj)
          {
            auto _klass = cast(GArrowExtensionDataTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)dataType);
            if (_klass.equal)
              return (cast(typeof(&_vfuncEqualTramp))_klass.equal)(dataType, otherDataType);
            return typeof(return).init;
          }

          bool _dretval;

          try
          {
            _dretval = _obj.vfuncEqual(gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow22.extension_data_type.ExtensionDataType)(cast(void*)otherDataType, No.Take));
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid_apache.arrow22.extension_data_type.ExtensionDataType.vfuncEqual");
          }
          auto _retval = cast(gboolean)_dretval;

          return _retval;
        }

        _klass.equal = cast(typeof(_klass.equal))&_vfuncEqualTramp;
        break;
      }
      case "get_array_gtype":
      {
        static extern(C) GType _vfuncGetArrayGtypeTramp(GArrowExtensionDataType* dataType) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrow22.extension_data_type.ExtensionDataType)(cast(void*)dataType);
          if (!_obj)
          {
            auto _klass = cast(GArrowExtensionDataTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)dataType);
            if (_klass.getArrayGtype)
              return (cast(typeof(&_vfuncGetArrayGtypeTramp))_klass.getArrayGtype)(dataType);
            return typeof(return).init;
          }

          gid.gobject2.types.GType _dretval;

          try
          {
            _dretval = _obj.vfuncGetArrayGtype();
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid_apache.arrow22.extension_data_type.ExtensionDataType.vfuncGetArrayGtype");
          }
          auto _retval = cast(GType)_dretval;

          return _retval;
        }

        _klass.getArrayGtype = cast(typeof(_klass.getArrayGtype))&_vfuncGetArrayGtypeTramp;
        break;
      }
      case "get_extension_name":
      {
        static extern(C) char* _vfuncGetExtensionNameTramp(GArrowExtensionDataType* dataType) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrow22.extension_data_type.ExtensionDataType)(cast(void*)dataType);
          if (!_obj)
          {
            auto _klass = cast(GArrowExtensionDataTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)dataType);
            if (_klass.getExtensionName)
              return (cast(typeof(&_vfuncGetExtensionNameTramp))_klass.getExtensionName)(dataType);
            return typeof(return).init;
          }

          string _dretval;

          try
          {
            _dretval = _obj.vfuncGetExtensionName();
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid_apache.arrow22.extension_data_type.ExtensionDataType.vfuncGetExtensionName");
          }
          auto _retval = toCString!(Yes.Malloc, No.Nullable)(_dretval);

          return _retval;
        }

        _klass.getExtensionName = cast(typeof(_klass.getExtensionName))&_vfuncGetExtensionNameTramp;
        break;
      }
      case "serialize":
      {
        static extern(C) GBytes* _vfuncSerializeTramp(GArrowExtensionDataType* dataType) nothrow
        {
          gidAttachThread();
          auto _obj = gid.gobject2.object.ObjectWrap._vfuncDObject!(gid_apache.arrow22.extension_data_type.ExtensionDataType)(cast(void*)dataType);
          if (!_obj)
          {
            auto _klass = cast(GArrowExtensionDataTypeClass*)gid.gobject2.object.ObjectWrap._vfuncClassOf(cast(void*)dataType);
            if (_klass.serialize)
              return (cast(typeof(&_vfuncSerializeTramp))_klass.serialize)(dataType);
            return typeof(return).init;
          }

          gid.glib2.bytes.Bytes _dretval;

          try
          {
            _dretval = _obj.vfuncSerialize();
          }
          catch (Exception e)
          {
            gidInvokeCallbackExceptionHandler(e, "gid_apache.arrow22.extension_data_type.ExtensionDataType.vfuncSerialize");
          }
          auto _retval = _dretval ? cast(GBytes*)_dretval._cPtr(Yes.Dup) : null;

          return _retval;
        }

        _klass.serialize = cast(typeof(_klass.serialize))&_vfuncSerializeTramp;
        break;
      }
      default:
      break;
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow22.extension_data_type.ExtensionDataType]
class ExtensionDataTypeGidBuilderImpl(T) : gid_apache.arrow22.data_type.DataTypeGidBuilderImpl!T
{

  /** */
  T storageDataType(gid_apache.arrow22.data_type.DataType propval) nothrow
  {
    return setProperty("storage-data-type", propval);
  }
}

/// Fluent builder for [gid_apache.arrow22.extension_data_type.ExtensionDataType]
final class ExtensionDataTypeGidBuilder : ExtensionDataTypeGidBuilderImpl!ExtensionDataTypeGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  ExtensionDataType build() nothrow
  {
    return new ExtensionDataType(cast(void*)createGObject(ExtensionDataType._getGType), Yes.Take);
  }
}
