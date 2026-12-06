/// Module for [DenseUnionScalar] class
module gid_apache.arrow22.dense_union_scalar;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow22.c.functions;
import gid_apache.arrow22.c.types;
import gid_apache.arrow22.dense_union_data_type;
import gid_apache.arrow22.scalar;
import gid_apache.arrow22.types;
import gid_apache.arrow22.union_scalar;

/** */
@gidGir("DenseUnionScalar", "DenseUnionScalarClass")
class DenseUnionScalar : gid_apache.arrow22.union_scalar.UnionScalar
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
    return cast(void function())garrow_dense_union_scalar_get_type != &gidSymbolNotFound ? garrow_dense_union_scalar_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowDenseUnionScalar";
  }

  /** Returns `this`, for use in `with` statements. */
  override DenseUnionScalar self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow22.dense_union_scalar.DenseUnionScalar]
      Returns: New builder object
  */
  static DenseUnionScalarGidBuilder builder() nothrow
  {
    return new DenseUnionScalarGidBuilder;
  }

  /** */
  this(gid_apache.arrow22.dense_union_data_type.DenseUnionDataType dataType, byte typeCode, gid_apache.arrow22.scalar.Scalar value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowDenseUnionScalar* _cretval;
      _cretval = garrow_dense_union_scalar_new(dataType ? cast(GArrowDenseUnionDataType*)dataType._cPtr(No.Dup) : null, typeCode, value ? cast(GArrowScalar*)value._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow22.dense_union_scalar.DenseUnionScalar]
class DenseUnionScalarGidBuilderImpl(T) : gid_apache.arrow22.union_scalar.UnionScalarGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow22.dense_union_scalar.DenseUnionScalar]
final class DenseUnionScalarGidBuilder : DenseUnionScalarGidBuilderImpl!DenseUnionScalarGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  DenseUnionScalar build() nothrow
  {
    return new DenseUnionScalar(cast(void*)createGObject(DenseUnionScalar._getGType), Yes.Take);
  }
}
