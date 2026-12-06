/// Module for [NullArray] class
module gid_apache.arrow23.null_array;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow23.array;
import gid_apache.arrow23.c.functions;
import gid_apache.arrow23.c.types;
import gid_apache.arrow23.types;

/** */
@gidGir("NullArray", "NullArrayClass")
class NullArray : gid_apache.arrow23.array.Array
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
    return cast(void function())garrow_null_array_get_type != &gidSymbolNotFound ? garrow_null_array_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowNullArray";
  }

  /** Returns `this`, for use in `with` statements. */
  override NullArray self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow23.null_array.NullArray]
      Returns: New builder object
  */
  static NullArrayGidBuilder builder() nothrow
  {
    return new NullArrayGidBuilder;
  }

  /** */
  this(long length) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowNullArray* _cretval;
      _cretval = garrow_null_array_new(length);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow23.null_array.NullArray]
class NullArrayGidBuilderImpl(T) : gid_apache.arrow23.array.ArrayGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow23.null_array.NullArray]
final class NullArrayGidBuilder : NullArrayGidBuilderImpl!NullArrayGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  NullArray build() nothrow
  {
    return new NullArray(cast(void*)createGObject(NullArray._getGType), Yes.Take);
  }
}
