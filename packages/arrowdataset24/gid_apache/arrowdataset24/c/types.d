/// C types for arrowdataset24 library
module gid_apache.arrowdataset24.c.types;

public import gid.core.basictypes;
public import gid_apache.arrow24.c.types;

/// GIR namespace of the binding (used to export D-defined GObject types to GIR)
enum string _gidGirNamespace = "ArrowDataset";

/// GIR namespace version of the binding
enum string _gidGirVersion = "24.0";

/// C headers of the binding library (included by the C headers of D libraries using its types)
enum string[] _gidGirCIncludes = ["arrow-dataset-glib/arrow-dataset-glib.h"];

/**
    They are corresponding to `arrow::dataset::SegmentEncoding` values.
*/
@gidGir("SegmentEncoding")
enum GADatasetSegmentEncoding
{
  /**
      No encoding.
  */
  None = 0,

  /**
      Segment values are URL-encoded.
  */
  Uri = 1,
}

/** */
struct GADatasetCSVFileFormat
{
  /** */
  GADatasetFileFormat parentInstance;
}

/** */
struct GADatasetCSVFileFormatClass
{
  /** */
  GADatasetFileFormatClass parentClass;
}

/** */
struct GADatasetDataset
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetDatasetClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetDatasetFactory
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetDatasetFactoryClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetDirectoryPartitioning
{
  /** */
  GADatasetKeyValuePartitioning parentInstance;
}

/** */
struct GADatasetDirectoryPartitioningClass
{
  /** */
  GADatasetKeyValuePartitioningClass parentClass;
}

/** */
struct GADatasetFileFormat
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetFileFormatClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetFileSystemDataset
{
  /** */
  GADatasetDataset parentInstance;
}

/** */
struct GADatasetFileSystemDatasetClass
{
  /** */
  GADatasetDatasetClass parentClass;
}

/** */
struct GADatasetFileSystemDatasetFactory
{
  /** */
  GADatasetDatasetFactory parentInstance;
}

/** */
struct GADatasetFileSystemDatasetFactoryClass
{
  /** */
  GADatasetDatasetFactoryClass parentClass;
}

/** */
struct GADatasetFileSystemDatasetWriteOptions
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetFileSystemDatasetWriteOptionsClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetFileWriteOptions
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetFileWriteOptionsClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetFileWriter
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetFileWriterClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetFinishOptions
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetFinishOptionsClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetFragment
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetFragmentClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetHivePartitioning
{
  /** */
  GADatasetKeyValuePartitioning parentInstance;
}

/** */
struct GADatasetHivePartitioningClass
{
  /** */
  GADatasetKeyValuePartitioningClass parentClass;
}

/** */
struct GADatasetHivePartitioningOptions
{
  /** */
  GADatasetKeyValuePartitioningOptions parentInstance;
}

/** */
struct GADatasetHivePartitioningOptionsClass
{
  /** */
  GADatasetKeyValuePartitioningOptionsClass parentClass;
}

/** */
struct GADatasetIPCFileFormat
{
  /** */
  GADatasetFileFormat parentInstance;
}

/** */
struct GADatasetIPCFileFormatClass
{
  /** */
  GADatasetFileFormatClass parentClass;
}

/** */
struct GADatasetInMemoryFragment
{
  /** */
  GADatasetFragment parentInstance;
}

/** */
struct GADatasetInMemoryFragmentClass
{
  /** */
  GADatasetFragmentClass parentClass;
}

/** */
struct GADatasetKeyValuePartitioning
{
  /** */
  GADatasetPartitioning parentInstance;
}

/** */
struct GADatasetKeyValuePartitioningClass
{
  /** */
  GADatasetPartitioningClass parentClass;
}

/** */
struct GADatasetKeyValuePartitioningOptions
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetKeyValuePartitioningOptionsClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetParquetFileFormat
{
  /** */
  GADatasetFileFormat parentInstance;
}

/** */
struct GADatasetParquetFileFormatClass
{
  /** */
  GADatasetFileFormatClass parentClass;
}

/** */
struct GADatasetPartitioning
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetPartitioningClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetPartitioningFactoryOptions
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetPartitioningFactoryOptionsClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetScanner
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetScannerBuilder
{
  /** */
  GObject parentInstance;
}

/** */
struct GADatasetScannerBuilderClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GADatasetScannerClass
{
  /** */
  GObjectClass parentClass;
}

