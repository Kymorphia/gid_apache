/// Module for [LiteralExpression] class
module gid_apache.arrow25.literal_expression;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow25.c.functions;
import gid_apache.arrow25.c.types;
import gid_apache.arrow25.datum;
import gid_apache.arrow25.expression;
import gid_apache.arrow25.types;

/** */
@gidGir("LiteralExpression", "LiteralExpressionClass")
class LiteralExpression : gid_apache.arrow25.expression.Expression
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
    return cast(void function())garrow_literal_expression_get_type != &gidSymbolNotFound ? garrow_literal_expression_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowLiteralExpression";
  }

  /** Returns `this`, for use in `with` statements. */
  override LiteralExpression self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow25.literal_expression.LiteralExpression]
      Returns: New builder object
  */
  static LiteralExpressionGidBuilder builder() nothrow
  {
    return new LiteralExpressionGidBuilder;
  }

  /**
      Get `datum` property.
      Returns: The datum of this literal.
  */
  @property gid_apache.arrow25.datum.Datum datum() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(gid_apache.arrow25.datum.Datum)("datum");
  }

  /** */
  this(gid_apache.arrow25.datum.Datum datum) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowLiteralExpression* _cretval;
      _cretval = garrow_literal_expression_new(datum ? cast(GArrowDatum*)datum._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow25.literal_expression.LiteralExpression]
class LiteralExpressionGidBuilderImpl(T) : gid_apache.arrow25.expression.ExpressionGidBuilderImpl!T
{

  /**
      Set `datum` property.
      Params:
        propval = The datum of this literal.
      Returns: Builder instance for fluent chaining
  */
  T datum(gid_apache.arrow25.datum.Datum propval) nothrow
  {
    return setProperty("datum", propval);
  }
}

/// Fluent builder for [gid_apache.arrow25.literal_expression.LiteralExpression]
final class LiteralExpressionGidBuilder : LiteralExpressionGidBuilderImpl!LiteralExpressionGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  LiteralExpression build() nothrow
  {
    return new LiteralExpression(cast(void*)createGObject(LiteralExpression._getGType), Yes.Take);
  }
}
