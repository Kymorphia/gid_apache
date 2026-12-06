/// Module for [Endpoint] class
module gid_apache.arrowflight22.endpoint;

public import gid.core.basictypes;
import gid.core.utils;
import gid.gobject2.gid_builder;
import gid.gobject2.object;
import gid_apache.arrowflight22.c.functions;
import gid_apache.arrowflight22.c.types;
import gid_apache.arrowflight22.location;
import gid_apache.arrowflight22.ticket;
import gid_apache.arrowflight22.types;

/** */
@gidGir("Endpoint", "EndpointClass")
class Endpoint : gid.gobject2.object.ObjectWrap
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
    return cast(void function())gaflight_endpoint_get_type != &gidSymbolNotFound ? gaflight_endpoint_get_type() : cast(GType)0;
  }

  /** */
  override @property GType _gType() nothrow
  {
    return _getGType();
  }

  /** */
  override @property string _gTypeName() nothrow
  {
    return "GAFlightEndpoint";
  }

  /** Returns `this`, for use in `with` statements. */
  override Endpoint self() nothrow
  {
    return this;
  }

  /**
      Get builder for [gid_apache.arrowflight22.endpoint.Endpoint]
      Returns: New builder object
  */
  static EndpointGidBuilder builder() nothrow
  {
    return new EndpointGidBuilder;
  }

  /**
      Get `ticket` property.
      Returns: Opaque ticket identify; use with DoGet RPC.
  */
  @property gid_apache.arrowflight22.ticket.Ticket ticket() nothrow
  {
    return gid.gobject2.object.ObjectWrap.getProperty!(gid_apache.arrowflight22.ticket.Ticket)("ticket");
  }

  /** */
  this(gid_apache.arrowflight22.ticket.Ticket ticket, gid_apache.arrowflight22.location.Location[] locations) nothrow
  {
    if (_usesDSubclassGType) // D subclass GType (see gid.gobject2.object.DigSubclass)
    {
      this(_newDSubclassGObject(_dSubclassGType, true), Yes.Take);
    }
    else
    {
      GAFlightEndpoint* _cretval;
      auto _locations = gListFromD!(gid_apache.arrowflight22.location.Location)(locations);
      scope(exit) containerFree!(GList*, gid_apache.arrowflight22.location.Location, GidOwnership.None)(_locations);
      _cretval = gaflight_endpoint_new(ticket ? cast(GAFlightTicket*)ticket._cPtr(No.Dup) : null, _locations);
      this(_cretval, Yes.Take);
    }
  }

  /** */
  bool equal(gid_apache.arrowflight22.endpoint.Endpoint otherEndpoint) nothrow
  {
    bool _retval;
    _retval = cast(bool)gaflight_endpoint_equal(cast(GAFlightEndpoint*)this._cPtr, otherEndpoint ? cast(GAFlightEndpoint*)otherEndpoint._cPtr(No.Dup) : null);
    return _retval;
  }

  /** */
  gid_apache.arrowflight22.location.Location[] getLocations() nothrow
  {
    GList* _cretval;
    _cretval = gaflight_endpoint_get_locations(cast(GAFlightEndpoint*)this._cPtr);
    auto _retval = gListToD!(gid_apache.arrowflight22.location.Location, GidOwnership.Full)(cast(GList*)_cretval);
    return _retval;
  }
}

/// Fluent builder implementation template for [gid_apache.arrowflight22.endpoint.Endpoint]
class EndpointGidBuilderImpl(T) : gid.gobject2.object.ObjectWrapGidBuilderImpl!T
{
}

/// Fluent builder for [gid_apache.arrowflight22.endpoint.Endpoint]
final class EndpointGidBuilder : EndpointGidBuilderImpl!EndpointGidBuilder
{
  /**
      Create object from builder.
      Returns: New object
  */
  Endpoint build() nothrow
  {
    return new Endpoint(cast(void*)createGObject(Endpoint._getGType), Yes.Take);
  }
}
