/// Module for [SubTreeFileSystem] class
module gid_apache.arrow23.sub_tree_file_system;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrow23.c.functions;
import gid_apache.arrow23.c.types;
import gid_apache.arrow23.file_system;
import gid_apache.arrow23.types;

/** */
@gidGir("SubTreeFileSystem", "SubTreeFileSystemClass")
class SubTreeFileSystem : gid_apache.arrow23.file_system.FileSystem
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
    return cast(void function())garrow_sub_tree_file_system_get_type != &gidSymbolNotFound ? garrow_sub_tree_file_system_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GArrowSubTreeFileSystem";
  }

  /** Returns `this`, for use in `with` statements. */
  override SubTreeFileSystem self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrow23.sub_tree_file_system.SubTreeFileSystem]
      Returns: New builder object
  */
  static SubTreeFileSystemGidBuilder builder() nothrow
  {
    return new SubTreeFileSystemGidBuilder;
  }

  /** */
  @property gid_apache.arrow23.file_system.FileSystem baseFileSystem() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(gid_apache.arrow23.file_system.FileSystem)("base-file-system");
  }

  /** */
  this(string basePath, gid_apache.arrow23.file_system.FileSystem baseFileSystem) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GArrowSubTreeFileSystem* _cretval;
      const(char)* _basePath = basePath.toCString!(No.Malloc, No.Nullable);
      _cretval = garrow_sub_tree_file_system_new(_basePath, baseFileSystem ? cast(GArrowFileSystem*)baseFileSystem._cPtr(No.Dup) : null);
      this(_cretval, Yes.Take);
    }
  }
}

/// Fluent builder implementation template for [gid_apache.arrow23.sub_tree_file_system.SubTreeFileSystem]
class SubTreeFileSystemGidBuilderImpl(T) : gid_apache.arrow23.file_system.FileSystemGidBuilderImpl!T
{

  /** */
  T baseFileSystem(gid_apache.arrow23.file_system.FileSystem propval) nothrow
  {
    return setProperty("base-file-system", propval);
  }
}

/// Fluent builder for [gid_apache.arrow23.sub_tree_file_system.SubTreeFileSystem]
final class SubTreeFileSystemGidBuilder : SubTreeFileSystemGidBuilderImpl!SubTreeFileSystemGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  SubTreeFileSystem build() nothrow
  {
    return new SubTreeFileSystem(cast(void*)createGObject(SubTreeFileSystem._getGType), Yes.Take);
  }
}
