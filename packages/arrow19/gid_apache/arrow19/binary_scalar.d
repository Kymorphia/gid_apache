/// Module for [BinaryScalar] class
module gid_apache.arrow19.binary_scalar;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow19.base_binary_scalar;
import gid_apache.arrow19.buffer;
import gid_apache.arrow19.c.functions;
import gid_apache.arrow19.c.types;
import gid_apache.arrow19.types;

/** */
@gidGir("BinaryScalar", "BinaryScalarClass")
class BinaryScalar : gid_apache.arrow19.base_binary_scalar.BaseBinaryScalar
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
    return cast(void function())garrow_binary_scalar_get_type != &gidSymbolNotFound ? garrow_binary_scalar_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowBinaryScalar";
  }

  /** Returns `this`, for use in `with` statements. */
  override BinaryScalar self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow19.binary_scalar.BinaryScalar]
      Returns: New builder object
  */
  static BinaryScalarGidBuilder builder() nothrow
  {
    return new BinaryScalarGidBuilder;
  }

  /** */
  this(gid_apache.arrow19.buffer.Buffer value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowBinaryScalar* _cretval;
      _cretval = garrow_binary_scalar_new(value ? cast(GArrowBuffer*)value._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow19.binary_scalar.BinaryScalar]
class BinaryScalarGidBuilderImpl(T) : gid_apache.arrow19.base_binary_scalar.BaseBinaryScalarGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow19.binary_scalar.BinaryScalar]
final class BinaryScalarGidBuilder : BinaryScalarGidBuilderImpl!BinaryScalarGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  BinaryScalar build() nothrow
  {
    return new BinaryScalar(cast(void*)createGObject(BinaryScalar._getGType), Yes.Take);
  }
}
