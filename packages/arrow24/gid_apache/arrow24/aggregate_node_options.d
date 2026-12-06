/// Module for [AggregateNodeOptions] class
module gid_apache.arrow24.aggregate_node_options;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid_apache.arrow24.aggregation;
import gid_apache.arrow24.c.functions;
import gid_apache.arrow24.c.types;
import gid_apache.arrow24.execute_node_options;
import gid_apache.arrow24.types;

/** */
@gidGir("AggregateNodeOptions", "AggregateNodeOptionsClass")
class AggregateNodeOptions : gid_apache.arrow24.execute_node_options.ExecuteNodeOptions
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
    return cast(void function())garrow_aggregate_node_options_get_type != &gidSymbolNotFound ? garrow_aggregate_node_options_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowAggregateNodeOptions";
  }

  /** Returns `this`, for use in `with` statements. */
  override AggregateNodeOptions self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow24.aggregate_node_options.AggregateNodeOptions]
      Returns: New builder object
  */
  static AggregateNodeOptionsGidBuilder builder() nothrow
  {
    return new AggregateNodeOptionsGidBuilder;
  }

  /** */
  this(gid_apache.arrow24.aggregation.Aggregation[] aggregations, string[] keys = null)
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowAggregateNodeOptions* _cretval;
      auto _aggregations = gListFromD!(gid_apache.arrow24.aggregation.Aggregation)(aggregations);
      scope(exit) containerFree!(GList*, gid_apache.arrow24.aggregation.Aggregation, GidOwnership.None)(_aggregations);
      size_t _nKeys;
      if (keys)
        _nKeys = cast(size_t)keys.length;

      auto _keys_arr = new char*[](keys.length);
      auto _keys = cast(char**)_keys_arr.ptr;
      foreach (i, s; keys) _keys[i] = s.toCString!(No.Malloc);
      GError *_err;
      _cretval = garrow_aggregate_node_options_new(_aggregations, _keys, _nKeys, &_err);
      if (_err)
        throw new ErrorWrap(_err, Yes.Take);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  gid_apache.arrow24.aggregation.Aggregation[] getAggregations() nothrow
  {
    GList* _cretval;
    _cretval = garrow_aggregate_node_options_get_aggregations(cast(GArrowAggregateNodeOptions*)this._cPtr);
    auto _retval = gListToD!(gid_apache.arrow24.aggregation.Aggregation, GidOwnership.None)(cast(GList*)_cretval);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow24.aggregate_node_options.AggregateNodeOptions]
class AggregateNodeOptionsGidBuilderImpl(T) : gid_apache.arrow24.execute_node_options.ExecuteNodeOptionsGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow24.aggregate_node_options.AggregateNodeOptions]
final class AggregateNodeOptionsGidBuilder : AggregateNodeOptionsGidBuilderImpl!AggregateNodeOptionsGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  AggregateNodeOptions build() nothrow
  {
    return new AggregateNodeOptions(cast(void*)createGObject(AggregateNodeOptions._getGType), Yes.Take);
  }
}
