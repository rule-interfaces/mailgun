import Coder
import Form
import Form_JSON
import HTTP
import HTTP_Router_Arguments
public import JSON
public import Mailgun

extension Mailgun.API.V3.Templates.Versions.GetDomainNameTemplateNameQuery.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("template_name", String.coder),
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Templates.Versions.Request.GetDomainNameTemplateNameQuery.fields), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((((), values.0), values.1), values.2)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.0.1, value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Templates.Versions.Create.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("template_name", String.coder),
                JSON.Member("request", HTTP.Body.Multipart.Arguments(Mailgun.API.V3.Templates.Versions.Request.Create.self))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((((), values.0), values.1), values.2)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.0.1, value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Templates.Versions.GetDomainNameTemplateNameVersionName.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("template_name", String.coder),
                JSON.Member("version_name", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((((), values.0), values.1), values.2)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.0.1, value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Templates.Versions.Replace.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("template_name", String.coder),
                JSON.Member("version_name", String.coder),
                JSON.Member("request", HTTP.Body.Multipart.Arguments(Mailgun.API.V3.Templates.Versions.Request.Replace.self), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((((), values.0), values.1), values.2), values.3)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.0.0.1, value.parameters.0.0.1, value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Templates.Versions.Delete.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("template_name", String.coder),
                JSON.Member("version_name", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((((), values.0), values.1), values.2)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.0.1, value.parameters.0.1, value.parameters.1) }
        )
    }
}
