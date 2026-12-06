/// Module for [ListScalar] class
module gid_apache.arrow19.list_scalar;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow19.base_list_scalar;
import gid_apache.arrow19.c.functions;
import gid_apache.arrow19.c.types;
import gid_apache.arrow19.list_array;
import gid_apache.arrow19.types;

/** */
@gidGir("ListScalar", "ListScalarClass")
class ListScalar : gid_apache.arrow19.base_list_scalar.BaseListScalar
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
    return cast(void function())garrow_list_scalar_get_type != &gidSymbolNotFound ? garrow_list_scalar_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowListScalar";
  }

  /** Returns `this`, for use in `with` statements. */
  override ListScalar self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow19.list_scalar.ListScalar]
      Returns: New builder object
  */
  static ListScalarGidBuilder builder() nothrow
  {
    return new ListScalarGidBuilder;
  }

  /** */
  this(gid_apache.arrow19.list_array.ListArray value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowListScalar* _cretval;
      _cretval = garrow_list_scalar_new(value ? cast(GArrowListArray*)value._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow19.list_scalar.ListScalar]
class ListScalarGidBuilderImpl(T) : gid_apache.arrow19.base_list_scalar.BaseListScalarGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow19.list_scalar.ListScalar]
final class ListScalarGidBuilder : ListScalarGidBuilderImpl!ListScalarGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  ListScalar build() nothrow
  {
    return new ListScalar(cast(void*)createGObject(ListScalar._getGType), Yes.Take);
  }
}
