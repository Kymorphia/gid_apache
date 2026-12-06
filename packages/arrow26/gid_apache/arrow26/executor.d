/// Module for [Executor] class
module gid_apache.arrow26.executor;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow26.c.functions;
import gid_apache.arrow26.c.types;
import gid_apache.arrow26.types;

/** */
@gidGir("Executor", "ExecutorClass")
class Executor : gid.gobject2.object.ObjectWrap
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
    return cast(void function())garrow_executor_get_type != &gidSymbolNotFound ? garrow_executor_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowExecutor";
  }

  /** Returns `this`, for use in `with` statements. */
  override Executor self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow26.executor.Executor]
      Returns: New builder object
  */
  static ExecutorGidBuilder builder() nothrow
  {
    return new ExecutorGidBuilder;
  }
}

/// Fluent builder implementation template for [gid_apache.arrow26.executor.Executor]
class ExecutorGidBuilderImpl(T) : gid.gobject2.object.ObjectWrapGidBuilderImpl!T
{

  /** */
  T executor(void* propval) nothrow
  {
    return setProperty("executor", propval);
  }
}

/// Fluent builder for [gid_apache.arrow26.executor.Executor]
final class ExecutorGidBuilder : ExecutorGidBuilderImpl!ExecutorGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  Executor build() nothrow
  {
    return new Executor(cast(void*)createGObject(Executor._getGType), Yes.Take);
  }
}
