/// Module for [HashJoinNodeOptions] class
module gid_apache.arrow21.hash_join_node_options;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.error;
import gid.gobject2.gid_builder;
import gid_apache.arrow21.c.functions;
import gid_apache.arrow21.c.types;
import gid_apache.arrow21.execute_node_options;
import gid_apache.arrow21.types;

/** */
@gidGir("HashJoinNodeOptions", "HashJoinNodeOptionsClass")
class HashJoinNodeOptions : gid_apache.arrow21.execute_node_options.ExecuteNodeOptions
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
    return cast(void function())garrow_hash_join_node_options_get_type != &gidSymbolNotFound ? garrow_hash_join_node_options_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowHashJoinNodeOptions";
  }

  /** Returns `this`, for use in `with` statements. */
  override HashJoinNodeOptions self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow21.hash_join_node_options.HashJoinNodeOptions]
      Returns: New builder object
  */
  static HashJoinNodeOptionsGidBuilder builder() nothrow
  {
    return new HashJoinNodeOptionsGidBuilder;
  }

  /** */
  this(gid_apache.arrow21.types.JoinType type, string[] leftKeys, string[] rightKeys)
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowHashJoinNodeOptions* _cretval;
      size_t _nLeftKeys;
      if (leftKeys)
        _nLeftKeys = cast(size_t)leftKeys.length;

      auto _leftKeys_arr = new char*[](leftKeys.length);
      auto _leftKeys = cast(char**)_leftKeys_arr.ptr;
      foreach (i, s; leftKeys) _leftKeys[i] = s.toCString!(No.Malloc);
      size_t _nRightKeys;
      if (rightKeys)
        _nRightKeys = cast(size_t)rightKeys.length;

      auto _rightKeys_arr = new char*[](rightKeys.length);
      auto _rightKeys = cast(char**)_rightKeys_arr.ptr;
      foreach (i, s; rightKeys) _rightKeys[i] = s.toCString!(No.Malloc);
      GError *_err;
      _cretval = garrow_hash_join_node_options_new(type, _leftKeys, _nLeftKeys, _rightKeys, _nRightKeys, &_err);
      if (_err)
        throw new ErrorWrap(_err, Yes.Take);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  bool setLeftOutputs(string[] outputs)
  {
    bool _retval;
    size_t _nOutputs;
    if (outputs)
      _nOutputs = cast(size_t)outputs.length;

    auto _outputs_arr = new char*[](outputs.length);
    auto _outputs = cast(char**)_outputs_arr.ptr;
    foreach (i, s; outputs) _outputs[i] = s.toCString!(No.Malloc);
    GError *_err;
    _retval = cast(bool)garrow_hash_join_node_options_set_left_outputs(cast(GArrowHashJoinNodeOptions*)this._cPtr, _outputs, _nOutputs, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }

  /** */
  bool setRightOutputs(string[] outputs)
  {
    bool _retval;
    size_t _nOutputs;
    if (outputs)
      _nOutputs = cast(size_t)outputs.length;

    auto _outputs_arr = new char*[](outputs.length);
    auto _outputs = cast(char**)_outputs_arr.ptr;
    foreach (i, s; outputs) _outputs[i] = s.toCString!(No.Malloc);
    GError *_err;
    _retval = cast(bool)garrow_hash_join_node_options_set_right_outputs(cast(GArrowHashJoinNodeOptions*)this._cPtr, _outputs, _nOutputs, &_err);
    if (_err)
      throw new ErrorWrap(_err, Yes.Take);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow21.hash_join_node_options.HashJoinNodeOptions]
class HashJoinNodeOptionsGidBuilderImpl(T) : gid_apache.arrow21.execute_node_options.ExecuteNodeOptionsGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow21.hash_join_node_options.HashJoinNodeOptions]
final class HashJoinNodeOptionsGidBuilder : HashJoinNodeOptionsGidBuilderImpl!HashJoinNodeOptionsGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  HashJoinNodeOptions build() nothrow
  {
    return new HashJoinNodeOptions(cast(void*)createGObject(HashJoinNodeOptions._getGType), Yes.Take);
  }
}
