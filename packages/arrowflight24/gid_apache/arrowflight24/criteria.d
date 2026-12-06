/// Module for [Criteria] class
module gid_apache.arrowflight24.criteria;

public import gid.core.basictypes;
import gid.core.utils;
import gid.glib2.bytes;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrowflight24.c.functions;
import gid_apache.arrowflight24.c.types;
import gid_apache.arrowflight24.types;

/** */
@gidGir("Criteria", "CriteriaClass")
class Criteria : gid.gobject2.object.ObjectWrap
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
    return cast(void function())gaflight_criteria_get_type != &gidSymbolNotFound ? gaflight_criteria_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GAFlightCriteria";
  }

  /** Returns `this`, for use in `with` statements. */
  override Criteria self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrowflight24.criteria.Criteria]
      Returns: New builder object
  */
  static CriteriaGidBuilder builder() nothrow
  {
    return new CriteriaGidBuilder;
  }

  /**
      Get `expression` property.
      Returns: Opaque criteria expression, dependent on server implementation.
  */
  @property gid.glib2.bytes.Bytes expression() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(gid.glib2.bytes.Bytes)("expression");
  }

  /**
      Set `expression` property.
      Params:
        propval = Opaque criteria expression, dependent on server implementation.
  */
  @property void expression(gid.glib2.bytes.Bytes propval) nothrow
  {
    gid.gobject2.object.ObjectWrap.setProperty!(gid.glib2.bytes.Bytes)("expression", propval);
  }

  /** */
  this(gid.glib2.bytes.Bytes expression) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GAFlightCriteria* _cretval;
      _cretval = gaflight_criteria_new(expression ? cast(GBytes*)expression._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrowflight24.criteria.Criteria]
class CriteriaGidBuilderImpl(T) : gid.gobject2.object.ObjectWrapGidBuilderImpl!T
{

  /**
      Set `expression` property.
      Params:
        propval = Opaque criteria expression, dependent on server implementation.
      Returns: Builder instance for fluent chaining
  */
  T expression(gid.glib2.bytes.Bytes propval) nothrow
  {
    return setProperty("expression", propval);
  }
}

/// Fluent builder for [gid_apache.arrowflight24.criteria.Criteria]
final class CriteriaGidBuilder : CriteriaGidBuilderImpl!CriteriaGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  Criteria build() nothrow
  {
    return new Criteria(cast(void*)createGObject(Criteria._getGType), Yes.Take);
  }
}
