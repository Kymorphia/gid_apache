/// Module for [ChunkedArrayDatum] class
module gid_apache.arrow21.chunked_array_datum;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow21.c.functions;
import gid_apache.arrow21.c.types;
import gid_apache.arrow21.chunked_array;
import gid_apache.arrow21.datum;
import gid_apache.arrow21.types;

/** */
@gidGir("ChunkedArrayDatum", "ChunkedArrayDatumClass")
class ChunkedArrayDatum : gid_apache.arrow21.datum.Datum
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
    return cast(void function())garrow_chunked_array_datum_get_type != &gidSymbolNotFound ? garrow_chunked_array_datum_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowChunkedArrayDatum";
  }

  /** Returns `this`, for use in `with` statements. */
  override ChunkedArrayDatum self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow21.chunked_array_datum.ChunkedArrayDatum]
      Returns: New builder object
  */
  static ChunkedArrayDatumGidBuilder builder() nothrow
  {
    return new ChunkedArrayDatumGidBuilder;
  }

  /** */
  @property gid_apache.arrow21.chunked_array.ChunkedArray value() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(gid_apache.arrow21.chunked_array.ChunkedArray)("value");
  }

  /** */
  this(gid_apache.arrow21.chunked_array.ChunkedArray value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowChunkedArrayDatum* _cretval;
      _cretval = garrow_chunked_array_datum_new(value ? cast(GArrowChunkedArray*)value._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow21.chunked_array_datum.ChunkedArrayDatum]
class ChunkedArrayDatumGidBuilderImpl(T) : gid_apache.arrow21.datum.DatumGidBuilderImpl!T
{

  /** */
  T value(gid_apache.arrow21.chunked_array.ChunkedArray propval) nothrow
  {
    return setProperty("value", propval);
  }
}

/// Fluent builder for [gid_apache.arrow21.chunked_array_datum.ChunkedArrayDatum]
final class ChunkedArrayDatumGidBuilder : ChunkedArrayDatumGidBuilderImpl!ChunkedArrayDatumGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  ChunkedArrayDatum build() nothrow
  {
    return new ChunkedArrayDatum(cast(void*)createGObject(ChunkedArrayDatum._getGType), Yes.Take);
  }
}
