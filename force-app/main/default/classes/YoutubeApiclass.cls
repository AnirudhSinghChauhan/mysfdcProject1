public class YoutubeApiclass {
    public String kind;
    public String etag;
    public pageInfo pageInfo;
    public List<items> items;

    public class pageInfo {
        public Integer totalResults;
        public Integer resultsPerPage;
    }

    public class efault {
        public String url;
        public Integer width;
        public Integer height;
    }

    public class medium {
        public String url;
        public Integer width;
        public Integer height;
    }

    public class high {
        public String url;
        public Integer width;
        public Integer height;
    }

    public class thumbnails {
        public efault efault;
        public medium medium;
        public high high;
    }

    public class localized {
        public String title;
        public String description;
    }

    public class snippet {
        public String title;
        public String description;
        public String customUrl;
        public String publishedAt;
        public thumbnails thumbnails;
        public localized localized;
        public String country;
    }

    public class statistics {
        public String viewCount;
        public String subscriberCount;
        public Boolean hiddenSubscriberCount;
        public String videoCount;
    }

    public class items {
        public String kind;
        public String etag;
        public String id;
        public snippet snippet;
        public statistics statistics;
    }

    public static YoutubeApiclass parse(String json) {
        return (YoutubeApiclass) System.JSON.deserialize(json, YoutubeApiclass.class);
    }
}