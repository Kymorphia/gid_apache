/// Module for [RecordBatchDatum] class
module gid_apache.arrow19.record_batch_datum;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow19.c.functions;
import gid_apache.arrow19.c.types;
import gid_apache.arrow19.datum;
import gid_apache.arrow19.record_batch;
import gid_apache.arrow19.types;

/** */
@gidGir("RecordBatchDatum", "RecordBatchDatumClass")
class RecordBatchDatum : gid_apache.arrow19.datum.Datum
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
    return cast(void function())garrow_record_batch_datum_get_type != &gidSymbolNotFound ? garrow_record_batch_datum_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowRecordBatchDatum";
  }

  /** Returns `this`, for use in `with` statements. */
  override RecordBatchDatum self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow19.record_batch_datum.RecordBatchDatum]
      Returns: New builder object
  */
  static RecordBatchDatumGidBuilder builder() nothrow
  {
    return new RecordBatchDatumGidBuilder;
  }

  /** */
  @property gid_apache.arrow19.record_batch.RecordBatch value() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(gid_apache.arrow19.record_batch.RecordBatch)("value");
  }

  /** */
  this(gid_apache.arrow19.record_batch.RecordBatch value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowRecordBatchDatum* _cretval;
      _cretval = garrow_record_batch_datum_new(value ? cast(GArrowRecordBatch*)value._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow19.record_batch_datum.RecordBatchDatum]
class RecordBatchDatumGidBuilderImpl(T) : gid_apache.arrow19.datum.DatumGidBuilderImpl!T
{

  /** */
  T value(gid_apache.arrow19.record_batch.RecordBatch propval) nothrow
  {
    return setProperty("value", propval);
  }
}

/// Fluent builder for [gid_apache.arrow19.record_batch_datum.RecordBatchDatum]
final class RecordBatchDatumGidBuilder : RecordBatchDatumGidBuilderImpl!RecordBatchDatumGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  RecordBatchDatum build() nothrow
  {
    return new RecordBatchDatum(cast(void*)createGObject(RecordBatchDatum._getGType), Yes.Take);
  }
}
