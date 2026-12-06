/// C types for parquet26 library
module gid_apache.parquet26.c.types;

public import gid.core.basictypes;
public import gid_apache.arrow26.c.types;

/// GIR namespace of the binding (used to export D-defined GObject types to GIR)
enum string _gidGirNamespace = "Parquet";

/// GIR namespace version of the binding
enum string _gidGirVersion = "26.0";

/// C headers of the binding library (included by the C headers of D libraries using its types)
enum string[] _gidGirCIncludes = ["parquet-glib/parquet-glib.h"];

/** */
struct GParquetArrowFileReader
{
  /** */
  GObject parentInstance;
}

/** */
struct GParquetArrowFileReaderClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GParquetArrowFileWriter
{
  /** */
  GObject parentInstance;
}

/** */
struct GParquetArrowFileWriterClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GParquetBooleanStatistics
{
  /** */
  GParquetStatistics parentInstance;
}

/** */
struct GParquetBooleanStatisticsClass
{
  /** */
  GParquetStatisticsClass parentClass;
}

/** */
struct GParquetByteArrayStatistics
{
  /** */
  GParquetStatistics parentInstance;
}

/** */
struct GParquetByteArrayStatisticsClass
{
  /** */
  GParquetStatisticsClass parentClass;
}

/** */
struct GParquetColumnChunkMetadata
{
  /** */
  GObject parentInstance;
}

/** */
struct GParquetColumnChunkMetadataClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GParquetDoubleStatistics
{
  /** */
  GParquetStatistics parentInstance;
}

/** */
struct GParquetDoubleStatisticsClass
{
  /** */
  GParquetStatisticsClass parentClass;
}

/** */
struct GParquetFileMetadata
{
  /** */
  GObject parentInstance;
}

/** */
struct GParquetFileMetadataClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GParquetFixedLengthByteArrayStatistics
{
  /** */
  GParquetStatistics parentInstance;
}

/** */
struct GParquetFixedLengthByteArrayStatisticsClass
{
  /** */
  GParquetStatisticsClass parentClass;
}

/** */
struct GParquetFloatStatistics
{
  /** */
  GParquetStatistics parentInstance;
}

/** */
struct GParquetFloatStatisticsClass
{
  /** */
  GParquetStatisticsClass parentClass;
}

/** */
struct GParquetInt32Statistics
{
  /** */
  GParquetStatistics parentInstance;
}

/** */
struct GParquetInt32StatisticsClass
{
  /** */
  GParquetStatisticsClass parentClass;
}

/** */
struct GParquetInt64Statistics
{
  /** */
  GParquetStatistics parentInstance;
}

/** */
struct GParquetInt64StatisticsClass
{
  /** */
  GParquetStatisticsClass parentClass;
}

/** */
struct GParquetReaderProperties
{
  /** */
  GObject parentInstance;
}

/** */
struct GParquetReaderPropertiesClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GParquetRowGroupMetadata
{
  /** */
  GObject parentInstance;
}

/** */
struct GParquetRowGroupMetadataClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GParquetStatistics
{
  /** */
  GObject parentInstance;
}

/** */
struct GParquetStatisticsClass
{
  /** */
  GObjectClass parentClass;
}

/** */
struct GParquetWriterProperties
{
  /** */
  GObject parentInstance;
}

/** */
struct GParquetWriterPropertiesClass
{
  /** */
  GObjectClass parentClass;
}

