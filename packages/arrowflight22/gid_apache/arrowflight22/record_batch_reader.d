/// Module for [RecordBatchReader] class
module gid_apache.arrowflight22.record_batch_reader;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow22.table;
import gid_apache.arrowflight22.c.functions;
import gid_apache.arrowflight22.c.types;
import gid_apache.arrowflight22.stream_chunk;
import gid_apache.arrowflight22.types;

/** */
@gidGir("RecordBatchReader", "RecordBatchReaderClass")
class RecordBatchReader : gid.gobject2.object.ObjectWrap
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
    return cast(void function())gaflight_record_batch_reader_get_type != &gidSymbolNotFound ? gaflight_record_batch_reader_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GAFlightRecordBatchReader";
  }

  /** Returns `this`, for use in `with` statements. */
  override RecordBatchReader self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrowflight22.record_batch_reader.RecordBatchReader]
      Returns: New builder object
  */
  static RecordBatchReaderGidBuilder builder() nothrow
  {
    return new RecordBatchReaderGidBuilder;
  }

  /** */
  gid_apache.arrow22.table.Table readAll()
  {
    GArrowTable* _cretval;
    GError *_err;
    _cretval = gaflight_record_batch_reader_read_all(cast(GAFlightRecordBatchReader*)this._cPtr, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrow22.table.Table)(cast(GArrowTable*)_cretval, Yes.Take);
    return _retval;
  }

  /** */
  gid_apache.arrowflight22.stream_chunk.StreamChunk readNext()
  {
    GAFlightStreamChunk* _cretval;
    GError *_err;
    _cretval = gaflight_record_batch_reader_read_next(cast(GAFlightRecordBatchReader*)this._cPtr, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    auto _retval = gid.gobject2.object.ObjectWrap._getDObject!(gid_apache.arrowflight22.stream_chunk.StreamChunk)(cast(GAFlightStreamChunk*)_cretval, Yes.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrowflight22.record_batch_reader.RecordBatchReader]
class RecordBatchReaderGidBuilderImpl(T) : gid.gobject2.object.ObjectWrapGidBuilderImpl!T
{

  /** */
  T isOwner(bool propval) nothrow
  {
    return setProperty("is-owner", propval);
  }

  /** */
  T reader(void* propval) nothrow
  {
    return setProperty("reader", propval);
  }
}

/// Fluent builder for [gid_apache.arrowflight22.record_batch_reader.RecordBatchReader]
final class RecordBatchReaderGidBuilder : RecordBatchReaderGidBuilderImpl!RecordBatchReaderGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  RecordBatchReader build() nothrow
  {
    return new RecordBatchReader(cast(void*)createGObject(RecordBatchReader._getGType), Yes.Take);
  }
}
