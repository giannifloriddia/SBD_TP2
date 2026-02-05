package util;

import model.Animal;
import model.Servico;
import org.w3c.dom.Document;
import org.w3c.dom.Element;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.OutputKeys;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import java.io.StringWriter;
import java.util.List;

public class XMLExporter {

    public static String exportCompletoToXML(Animal animal, List<Servico> servicos) throws Exception {
        DocumentBuilderFactory docFactory = DocumentBuilderFactory.newInstance();
        DocumentBuilder docBuilder = docFactory.newDocumentBuilder();
        Document doc = docBuilder.newDocument();

        Element rootElement = doc.createElement("RegistoClinicoVetCare");
        doc.appendChild(rootElement);

        Element ficha = doc.createElement("FichaAnimal");
        rootElement.appendChild(ficha);

        addChild(doc, ficha, "ID", String.valueOf(animal.getIdAnimal()));
        addChild(doc, ficha, "Nome", animal.getNome());
        addChild(doc, ficha, "Transponder", animal.getnTransponder());
        addChild(doc, ficha, "Especie", animal.getEspecie());
        addChild(doc, ficha, "Raca", animal.getRaca());
        addChild(doc, ficha, "Sexo", animal.getSexo());
        addChild(doc, ficha, "DataNascimento", animal.getDataNascimento() != null ? animal.getDataNascimento().toString() : "N/A");
        addChild(doc, ficha, "EstadoReprodutivo", animal.getEstadoReprodutivo());
        addChild(doc, ficha, "Peso", String.valueOf(animal.getPeso()));
        addChild(doc, ficha, "NIFCliente", animal.getNifCliente());

        Element historicoElement = doc.createElement("HistoricoServicos");
        rootElement.appendChild(historicoElement);

        for (Servico s : servicos) {
            Element servico = doc.createElement("Servico");

            addChild(doc, servico, "DataHora", s.getDataHora() != null ? s.getDataHora().toString() : "N/A");
            addChild(doc, servico, "Localidade", s.getLocalidadeClinica());
            addChild(doc, servico, "Estado", s.getEstado());
            addChild(doc, servico, "Descricao", s.getDescricao());
            addChild(doc, servico, "Custo", String.valueOf(s.getCusto()));
            addChild(doc, servico, "VeterinarioEscalado", String.valueOf(s.getVeterinarioEscalado()));
            addChild(doc, servico, "DiaServico", s.getDiaServico() != null ? s.getDiaServico().toString() : "N/A");
            addChild(doc, servico, "Avaliacao", s.getAvaliacao());

            historicoElement.appendChild(servico);
        }

        TransformerFactory tf = TransformerFactory.newInstance();
        Transformer t = tf.newTransformer();
        t.setOutputProperty(OutputKeys.INDENT, "yes");
        t.setOutputProperty("{http://xml.apache.org/xslt}indent-amount", "2");
        StringWriter sw = new StringWriter();
        t.transform(new DOMSource(doc), new StreamResult(sw));
        return sw.toString();
    }

    private static void addChild(Document doc, Element parent, String tag, String value) {
        Element child = doc.createElement(tag);
        child.appendChild(doc.createTextNode(value != null ? value : "N/A"));
        parent.appendChild(child);
    }
}
