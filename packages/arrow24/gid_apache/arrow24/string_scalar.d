/// Module for [StringScalar] class
module gid_apache.arrow24.string_scalar;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow24.base_binary_scalar;
import gid_apache.arrow24.buffer;
import gid_apache.arrow24.c.functions;
import gid_apache.arrow24.c.types;
import gid_apache.arrow24.types;

/** */
@gidGir("StringScalar", "StringScalarClass")
class StringScalar : gid_apache.arrow24.base_binary_scalar.BaseBinaryScalar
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
    return cast(void function())garrow_string_scalar_get_type != &gidSymbolNotFound ? garrow_string_scalar_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowStringScalar";
  }

  /** Returns `this`, for use in `with` statements. */
  override StringScalar self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow24.string_scalar.StringScalar]
      Returns: New builder object
  */
  static StringScalarGidBuilder builder() nothrow
  {
    return new StringScalarGidBuilder;
  }

  /** */
  this(gid_apache.arrow24.buffer.Buffer value) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowStringScalar* _cretval;
      _cretval = garrow_string_scalar_new(value ? cast(GArrowBuffer*)value._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow24.string_scalar.StringScalar]
class StringScalarGidBuilderImpl(T) : gid_apache.arrow24.base_binary_scalar.BaseBinaryScalarGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow24.string_scalar.StringScalar]
final class StringScalarGidBuilder : StringScalarGidBuilderImpl!StringScalarGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  StringScalar build() nothrow
  {
    return new StringScalar(cast(void*)createGObject(StringScalar._getGType), Yes.Take);
  }
}
