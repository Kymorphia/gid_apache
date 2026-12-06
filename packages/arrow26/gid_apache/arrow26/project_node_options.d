/// Module for [ProjectNodeOptions] class
module gid_apache.arrow26.project_node_options;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid_apache.arrow26.c.functions;
import gid_apache.arrow26.c.types;
import gid_apache.arrow26.execute_node_options;
import gid_apache.arrow26.expression;
import gid_apache.arrow26.types;

/** */
@gidGir("ProjectNodeOptions", "ProjectNodeOptionsClass")
class ProjectNodeOptions : gid_apache.arrow26.execute_node_options.ExecuteNodeOptions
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
    return cast(void function())garrow_project_node_options_get_type != &gidSymbolNotFound ? garrow_project_node_options_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowProjectNodeOptions";
  }

  /** Returns `this`, for use in `with` statements. */
  override ProjectNodeOptions self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow26.project_node_options.ProjectNodeOptions]
      Returns: New builder object
  */
  static ProjectNodeOptionsGidBuilder builder() nothrow
  {
    return new ProjectNodeOptionsGidBuilder;
  }

  /** */
  this(gid_apache.arrow26.expression.Expression[] expressions, string[] names = null) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowProjectNodeOptions* _cretval;
      auto _expressions = gListFromD!(gid_apache.arrow26.expression.Expression)(expressions);
      scope(exit) containerFree!(GList*, gid_apache.arrow26.expression.Expression, GidOwnership.None)(_expressions);
      size_t _nNames;
      if (names)
        _nNames = cast(size_t)names.length;

      auto _names_arr = new char*[](names.length);
      auto _names = cast(char**)_names_arr.ptr;
      foreach (i, s; names) _names[i] = s.toCString!(No.Malloc);
      _cretval = garrow_project_node_options_new(_expressions, _names, _nNames);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  gid_apache.arrow26.expression.Expression[] getExpressions() nothrow
  {
    GList* _cretval;
    _cretval = garrow_project_node_options_get_expressions(cast(GArrowProjectNodeOptions*)this._cPtr);
    auto _retval = gListToD!(gid_apache.arrow26.expression.Expression, GidOwnership.None)(cast(GList*)_cretval);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow26.project_node_options.ProjectNodeOptions]
class ProjectNodeOptionsGidBuilderImpl(T) : gid_apache.arrow26.execute_node_options.ExecuteNodeOptionsGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrow26.project_node_options.ProjectNodeOptions]
final class ProjectNodeOptionsGidBuilder : ProjectNodeOptionsGidBuilderImpl!ProjectNodeOptionsGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  ProjectNodeOptions build() nothrow
  {
    return new ProjectNodeOptions(cast(void*)createGObject(ProjectNodeOptions._getGType), Yes.Take);
  }
}
